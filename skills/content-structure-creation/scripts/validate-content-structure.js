#!/usr/bin/env node

/**
 * Content Structure Validator
 *
 * Validates JSON against the TopicsGroupSchema (Zod).
 *
 * Usage:
 *   node validate-content-structure.js schema          Print the Zod schema source
 *   node validate-content-structure.js validate <json>  Validate a JSON string
 *   node validate-content-structure.js validate -f <file> Validate a JSON file
 *
 * Environment:
 *   KUROCO_OPENDEV_DIR  Path to Kuroco-opendev (default: auto-detected)
 */

const path = require('path');
const fs = require('fs');

// --- Resolve paths -----------------------------------------------------------

function findKurocoOpendev() {
  // 1. Explicit env var
  if (process.env.KUROCO_OPENDEV_DIR) {
    return process.env.KUROCO_OPENDEV_DIR;
  }

  // 2. Walk up from this script looking for Kuroco-opendev as a sibling or ancestor child
  let dir = __dirname;
  for (let i = 0; i < 10; i++) {
    const candidate = path.join(dir, 'Kuroco-opendev');
    if (fs.existsSync(candidate)) return candidate;
    const parent = path.dirname(dir);
    if (parent === dir) break;
    dir = parent;
  }

  // 3. Common layout: kuroco-skills sits next to Kuroco-opendev under a shared parent
  const fromSkills = path.resolve(__dirname, '..', '..', '..', '..', 'Kuroco-opendev');
  if (fs.existsSync(fromSkills)) return fromSkills;

  return null;
}

const KUROCO_OPENDEV = findKurocoOpendev();

const SCHEMA_RELATIVE_PATH =
  'rcms-vue/components/rcms-mng/src/common/zod_schemas/TopicsGroupSchema.js';

function resolveSchemaPath() {
  if (!KUROCO_OPENDEV) {
    console.error(
      'Error: Could not locate Kuroco-opendev directory.\n' +
        'Set KUROCO_OPENDEV_DIR environment variable or run from the Kuroco project tree.'
    );
    process.exit(1);
  }
  const schemaPath = path.join(KUROCO_OPENDEV, SCHEMA_RELATIVE_PATH);
  if (!fs.existsSync(schemaPath)) {
    console.error(`Error: Schema file not found at ${schemaPath}`);
    process.exit(1);
  }
  return schemaPath;
}

// --- Commands ----------------------------------------------------------------

function printSchema() {
  const schemaPath = resolveSchemaPath();
  const content = fs.readFileSync(schemaPath, 'utf-8');
  console.log(`Schema file: ${schemaPath}\n`);
  console.log(content);
}

function validateJson(jsonInput) {
  const schemaPath = resolveSchemaPath();

  // Ensure zod can be resolved from the schema's project
  const rcmsMngRoot = path.join(KUROCO_OPENDEV, 'rcms-vue/components/rcms-mng');
  const zodPath = path.join(rcmsMngRoot, 'node_modules/zod');
  if (!fs.existsSync(zodPath)) {
    console.error(
      `Error: zod not found at ${zodPath}\n` +
        'Run "yarn install" in rcms-vue/components/rcms-mng first.'
    );
    process.exit(1);
  }

  // Add node_modules to resolution path so the schema's require('zod') works
  const originalPaths = module.paths.slice();
  module.paths.unshift(path.join(rcmsMngRoot, 'node_modules'));

  let data;
  try {
    data = JSON.parse(jsonInput);
  } catch (e) {
    console.error('Error: Invalid JSON input.');
    console.error(e.message);
    process.exit(1);
  }

  try {
    const { TopicsGroupSchema } = require(schemaPath);
    const result = TopicsGroupSchema.safeParse(data);

    if (result.success) {
      console.log('Validation PASSED');
      console.log('\nParsed data:');
      console.log(JSON.stringify(result.data, null, 2));
    } else {
      console.error('Validation FAILED\n');
      for (const issue of result.error.issues) {
        const fieldPath = issue.path.length > 0 ? issue.path.join('.') : '(root)';
        console.error(`  [${fieldPath}] ${issue.message} (${issue.code})`);
      }
      process.exit(1);
    }
  } finally {
    module.paths.length = 0;
    module.paths.push(...originalPaths);
  }
}

// --- CLI ---------------------------------------------------------------------

const args = process.argv.slice(2);
const command = args[0];

if (!command || command === '--help' || command === '-h') {
  console.log(`Usage:
  node validate-content-structure.js schema              Print the Zod schema source
  node validate-content-structure.js validate '<json>'   Validate a JSON string
  node validate-content-structure.js validate -f <file>  Validate a JSON file

Environment variables:
  KUROCO_OPENDEV_DIR  Path to Kuroco-opendev directory`);
  process.exit(0);
}

if (command === 'schema') {
  printSchema();
} else if (command === 'validate') {
  let jsonInput;
  if (args[1] === '-f') {
    const filePath = args[2];
    if (!filePath) {
      console.error('Error: Missing file path after -f');
      process.exit(1);
    }
    if (!fs.existsSync(filePath)) {
      console.error(`Error: File not found: ${filePath}`);
      process.exit(1);
    }
    jsonInput = fs.readFileSync(filePath, 'utf-8');
  } else if (args[1]) {
    jsonInput = args[1];
  } else {
    console.error('Error: Provide JSON as an argument or use -f <file>');
    process.exit(1);
  }
  validateJson(jsonInput);
} else {
  console.error(`Unknown command: ${command}`);
  process.exit(1);
}
