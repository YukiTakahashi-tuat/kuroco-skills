#!/usr/bin/env bash
#
# validate.sh — Validate all skills under skills/
#
# Checks:
#   1. SKILL.md frontmatter contains name: and description:
#   2. references/ links in SKILL.md point to existing files
#   3. javascript_tool code examples use async IIFE (no bare top-level await)
#   4. SKILL.md frontmatter metadata contains required fields (author, version, lastUpdated)
#
# Usage: bash scripts/validate.sh
# Exit code: 0 = all pass, 1 = errors found

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS_DIR="$REPO_ROOT/skills"
ERRORS=0

red()   { printf '\033[1;31m%s\033[0m\n' "$1"; }
green() { printf '\033[1;32m%s\033[0m\n' "$1"; }
yellow(){ printf '\033[1;33m%s\033[0m\n' "$1"; }

error() {
  red "  ERROR: $1"
  ERRORS=$((ERRORS + 1))
}

header() {
  echo ""
  echo "=== $1 ==="
}

if [ ! -d "$SKILLS_DIR" ]; then
  red "ERROR: Skills directory not found: $SKILLS_DIR"
  exit 1
fi

# ---------------------------------------------------------------------------
# Check 1: Frontmatter validation
# ---------------------------------------------------------------------------
check_frontmatter() {
  header "Check 1: SKILL.md frontmatter"

  for skill_dir in "$SKILLS_DIR"/*/; do
    local skill_name
    skill_name="$(basename "$skill_dir")"
    local skill_md="$skill_dir/SKILL.md"

    if [ ! -f "$skill_md" ]; then
      error "$skill_name: SKILL.md not found"
      continue
    fi

    # Extract frontmatter (between first two --- lines)
    local frontmatter
    frontmatter="$(awk '/^---$/{if(++n==2) exit} n==1' "$skill_md")"

    if [ -z "$frontmatter" ]; then
      error "$skill_name: No YAML frontmatter found"
      continue
    fi

    if ! echo "$frontmatter" | grep -q '^name:'; then
      error "$skill_name: frontmatter missing 'name:' field"
    fi

    if ! echo "$frontmatter" | grep -q '^description:'; then
      error "$skill_name: frontmatter missing 'description:' field"
    fi

    if echo "$frontmatter" | grep -q '^name:' && echo "$frontmatter" | grep -q '^description:'; then
      green "  PASS: $skill_name frontmatter OK"
    fi
  done
}

# ---------------------------------------------------------------------------
# Check 2: Internal reference links
# ---------------------------------------------------------------------------
check_reference_links() {
  header "Check 2: references/ link targets"

  for skill_dir in "$SKILLS_DIR"/*/; do
    local skill_name
    skill_name="$(basename "$skill_dir")"
    local skill_md="$skill_dir/SKILL.md"

    if [ ! -f "$skill_md" ]; then
      continue
    fi

    # Extract references/ links from markdown: [text](references/foo.md)
    local links
    links="$(grep -oE '\]\(references/[^)]+\)' "$skill_md" | sed 's/\](//;s/)//' || true)"

    if [ -z "$links" ]; then
      green "  PASS: $skill_name (no references/ links)"
      continue
    fi

    local has_error=false
    while IFS= read -r link; do
      local target="$skill_dir/$link"
      if [ ! -f "$target" ]; then
        error "$skill_name: broken link '$link' (file not found)"
        has_error=true
      fi
    done <<< "$links"

    if [ "$has_error" = false ]; then
      green "  PASS: $skill_name references OK"
    fi
  done
}

# ---------------------------------------------------------------------------
# Check 3: javascript_tool code examples must use async IIFE
# ---------------------------------------------------------------------------
check_javascript_tool_await() {
  header "Check 3: javascript_tool async IIFE wrapping"

  for skill_dir in "$SKILLS_DIR"/*/; do
    local skill_name
    skill_name="$(basename "$skill_dir")"

    # Collect all markdown files in this skill (SKILL.md + references/)
    local md_files=()
    if [ -f "$skill_dir/SKILL.md" ]; then
      md_files+=("$skill_dir/SKILL.md")
    fi
    if [ -d "$skill_dir/references" ]; then
      for ref in "$skill_dir"/references/*.md; do
        [ -f "$ref" ] && md_files+=("$ref")
      done
    fi

    if [ ${#md_files[@]} -eq 0 ]; then
      continue
    fi

    # Check if this skill mentions javascript_tool at all
    local mentions_jstool=false
    for md_file in "${md_files[@]}"; do
      if grep -q 'javascript_tool' "$md_file" 2>/dev/null; then
        mentions_jstool=true
        break
      fi
    done

    if [ "$mentions_jstool" = false ]; then
      continue
    fi

    # For skills that use javascript_tool, check all code blocks using awk.
    # Awk extracts each ```javascript block, checks for 'await' without '(async',
    # and prints file:block_num for violations.
    local has_error=false
    for md_file in "${md_files[@]}"; do
      local relative_path="${md_file#"$SKILLS_DIR/"}"

      local violations
      violations="$(awk '
        /^```javascript/ { in_block=1; block_num++; has_await=0; has_async=0; next }
        /^```/ && in_block {
          if (has_await && !has_async) print block_num
          in_block=0; next
        }
        in_block && /await /  { has_await=1 }
        in_block && /\(async/ { has_async=1 }
      ' "$md_file")"

      if [ -n "$violations" ]; then
        while IFS= read -r block_num; do
          error "$relative_path: code block #$block_num has 'await' without async IIFE wrapper"
          has_error=true
        done <<< "$violations"
      fi
    done

    if [ "$has_error" = false ]; then
      green "  PASS: $skill_name javascript_tool code blocks OK"
    fi
  done
}

# ---------------------------------------------------------------------------
# Check 4: metadata fields in SKILL.md frontmatter
# ---------------------------------------------------------------------------
check_metadata() {
  header "Check 4: frontmatter metadata fields"

  for skill_dir in "$SKILLS_DIR"/*/; do
    local skill_name
    skill_name="$(basename "$skill_dir")"
    local skill_md="$skill_dir/SKILL.md"

    if [ ! -f "$skill_md" ]; then
      continue  # already reported in check_frontmatter
    fi

    # Extract frontmatter (between first two --- lines)
    local frontmatter
    frontmatter="$(awk '/^---$/{if(++n==2) exit} n==1' "$skill_md")"

    if [ -z "$frontmatter" ]; then
      continue  # already reported in check_frontmatter
    fi

    # Check for metadata block with required sub-fields
    local has_error=false

    if ! echo "$frontmatter" | grep -q '^metadata:'; then
      error "$skill_name: frontmatter missing 'metadata:' block"
      has_error=true
    else
      if ! echo "$frontmatter" | grep -q '^\s*version:'; then
        error "$skill_name: frontmatter metadata missing 'version' field"
        has_error=true
      fi

      if ! echo "$frontmatter" | grep -q '^\s*author:'; then
        error "$skill_name: frontmatter metadata missing 'author' field"
        has_error=true
      fi

      if ! echo "$frontmatter" | grep -q '^\s*lastUpdated:'; then
        error "$skill_name: frontmatter metadata missing 'lastUpdated' field"
        has_error=true
      fi
    fi

    if [ "$has_error" = false ]; then
      green "  PASS: $skill_name frontmatter metadata OK"
    fi
  done
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
echo "Validating skills in $SKILLS_DIR"

check_frontmatter
check_reference_links
check_javascript_tool_await
check_metadata

echo ""
if [ "$ERRORS" -gt 0 ]; then
  red "Validation FAILED: $ERRORS error(s) found"
  exit 1
else
  green "Validation PASSED: all checks OK"
  exit 0
fi
