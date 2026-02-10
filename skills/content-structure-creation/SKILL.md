---
name: kuroco-content-structure-creation
description: Guide for creating Kuroco Content Structures (TopicsGroup) via MCP tool. Keywords: "content structure", "create content definition", "TopicsGroup", "add_content_structure", "field definition", "custom fields", "ext_type", "ext_title", "text field", "WYSIWYG field", "select box", "checkbox", "image field", "file field", "relation", "field group", "repeatable fields", "topics_group", "MCP tool", "content definition", "field type", "select options", "checkbox options", "number field", "date field", "bool field", "location field", "json field", "block editor", "wysiwyg editor", "counter field", "table field", "csv table".
---

# Kuroco Content Structure Creation (with MCP)

Guide for creating Kuroco Content Structures (TopicsGroup) using an MCP tool.

**Source of Truth**: The Zod schema file is the **authoritative source** for field types, parameter names, and validation rules. The description in this skill is a convenience snapshot and **may be outdated**. Always read the live schema in the Kuroco repository at the path:
```
Kuroco-opendev/rcms-vue/components/rcms-mng/src/common/zod_schemas/TopicsGroupSchema.js
```
The validation script (see [Schema & Validation Script](#schema--validation-script)) can also be used to get the current zod schema, with the correct field types and accepted values.

## Table of Contents

- [Finding the MCP Tool](#finding-the-mcp-tool)
- [Schema & Validation Script](#schema--validation-script)
- [Basic Structure](#basic-structure)
- [Common Field Properties](#common-field-properties)
- [Field Type Reference](#field-type-reference)
- [Field Type Details](#field-type-details)
- [Field Groups (Repeatable)](#field-groups-repeatable)
- [Practical Examples](#practical-examples)

## Finding the MCP Tool

To create a Content Structure, you need to locate the appropriate MCP tool for adding content structures. The MCP server name and tool name are configured by each user, so they are **not fixed**.

**How to find the correct tool:**

1. Look through your available MCP tools for one related to adding/creating content structures (e.g., a tool whose name contains `add_content_structure` or similar).
2. If you cannot find a matching tool, **ask the user** which MCP server and tool they have configured for managing Kuroco content structures.
3. Once identified, use that tool with the JSON structure described below.

A Content Structure (TopicsGroup) defines the data schema for content items (Topics), including custom fields (extension columns).

## Schema & Validation Script

The Zod schema is the **single source of truth** for all field types, accepted `type` values, required parameters, and validation rules. A helper script is provided so you can read the live schema and validate JSON without having to parse the Zod file yourself.

**Script location:**

```
kuroco-skills/skills/content-structure-creation/scripts/validate-content-structure.js
```

**Zod schema location (authoritative source):**

```
Kuroco-opendev/rcms-vue/components/rcms-mng/src/common/zod_schemas/TopicsGroupSchema.js
```

### Recommended workflow

1. **Read the live schema** to get current field types and their exact `type` string values.
2. **Build your JSON** using the schema's field definitions.
3. **Validate** the JSON against the schema.
4. **Send** the validated JSON to the MCP tool.

### Reading the live schema

**Before constructing your JSON, always read the schema first** to check the up-to-date field types, `type` literal values, and required parameters. The schema may have changed since this skill document was written.

```bash
node kuroco-skills/skills/content-structure-creation/scripts/validate-content-structure.js schema
```

This prints the full Zod schema source. Use it to determine:
- Which `ext_type` / `type` pairs are valid
- Which parameters each field type accepts
- Which parameters are required vs optional

### Validating JSON before sending to MCP

**Always validate your JSON against the schema before calling the MCP tool.** This catches mismatched `ext_type`/`type` pairs, missing required fields, invalid option formats, and any other structural errors.

Validate an inline JSON string:

```bash
node kuroco-skills/skills/content-structure-creation/scripts/validate-content-structure.js validate '{"name":"Articles","fields":[{"ext_title":"Title","ext_type":0,"type":"text"}]}'
```

Validate from a file:

```bash
node kuroco-skills/skills/content-structure-creation/scripts/validate-content-structure.js validate -f /path/to/structure.json
```

On success the script prints `Validation PASSED` and the parsed data. On failure it prints each validation error with its field path, for example:

```
Validation FAILED

  [name] Topics Group name is required (too_small)
  [fields.0] Invalid input (invalid_union)
```

If validation fails, fix the errors and re-validate before calling the MCP tool.

**Note**: The script auto-detects the `Kuroco-opendev` directory by walking up the file tree. If it cannot find it, set the `KUROCO_OPENDEV_DIR` environment variable.

## Basic Structure

Top-level JSON structure:

```json
{
  "name": "Content structure name (required)",
  "description": "Description of the content structure (optional)",
  "fields": [
    // Array of field definitions or field groups (at least one required)
  ]
}
```

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `name` | string | Yes | Name of the content structure |
| `description` | string | No | Description of the content structure |
| `fields` | array | Yes | Array of field definitions or field groups (minimum 1) |

## Common Field Properties

Properties shared by all field types:

| Property | Type | Required | Description |
|----------|------|----------|-------------|
| `ext_title` | string | Yes | Display name of the field |
| `ext_type` | number | Yes | Field type identifier (see reference table below) |
| `type` | string | Yes | Field type name (see reference table below) |
| `ext_slug` | string | No | Slug for API access |
| `ext_help_msg` | string | No | Help text displayed to editors |
| `repetitions` | number | No | Number of repetitions allowed |
| `required` | boolean | No | Whether the field is required |
| `searchable` | boolean | No | Whether the field is searchable |
| `template` | string | No | Custom template HTML |

## Field Type Reference

> **Note**: This table is a static snapshot. Always verify `ext_type`/`type` pairs against the live Zod schema (run the `schema` command above) — values may have changed.

| ext_type | type | Description |
|----------|------|-------------|
| 0 | `text` | Single-line text input |
| 1 | `textarea` | Multi-line text area |
| 2 | `select` | Select box (single choice) |
| 4 | `image` | Image upload |
| 5 | `checkbox` | Checkbox (multiple choice) |
| 6 | `wysiwyg` | WYSIWYG rich text editor |
| 7 | `link` | URL link input |
| 8 | `date` | Date/datetime picker |
| 9 | `file` | File upload |
| 10 | `table` | Table input |
| 11 | `location` | Geolocation (map) |
| 13 | `textauto` | Autocomplete text |
| 20 | `relation` | Relation (reference to other records) |
| 21 | `html` | HTML code input |
| 27 | `s3file` | Amazon S3 file upload |
| 28 | `json` | JSON data input |
| 29 | `csvtable` | CSV table |
| 30 | `filemanager` | File manager |
| 31 | `vimeo` | Vimeo video upload |
| 32 | `api` | External API integration |
| 33 | `gcsfile` | Google Cloud Storage file upload |
| 34 | `counter` | Auto-increment counter |
| 35 | `number` | Numeric input |
| 36 | `bool` | Boolean (ON/OFF toggle) |
| 37 | `csvtable_checkbox` | CSV table checkbox |
| 38 | `block_editor` | Block-based content editor |

## Field Type Details

> **Note**: The details below are a static snapshot for quick reference. If any value conflicts with what the live Zod schema defines, **the Zod schema takes precedence**. Read the schema first to confirm accepted values.

### Text (ext_type: 0, type: "text")

Single-line text input field.

```json
{
  "ext_title": "Title",
  "ext_type": 0,
  "type": "text",
  "required": true,
  "searchable": true,
  "placeholder": "Enter text...",
  "default_value": "",
  "min_length": 0,
  "max_length": 255,
  "type_limitation": "email"
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `placeholder` | string | Placeholder text |
| `default_value` | string | Default value |
| `min_length` | number | Minimum character count |
| `max_length` | number | Maximum character count |
| `type_limitation` | string | Input validation type: `"email"`, `"tel"`, `"zip"`, `"url"`, `"number"`, `"regex"` |
| `regex` | string | Regex pattern (when type_limitation is `"regex"`) |

### Textarea (ext_type: 1, type: "textarea")

Multi-line text input area.

```json
{
  "ext_title": "Description",
  "ext_type": 1,
  "type": "textarea",
  "placeholder": "Enter description...",
  "width": "100%",
  "height": "200px",
  "min_length": 0,
  "max_length": 10000
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `width` | string | Input width (e.g., `"100%"`, `"500px"`) |
| `height` | string | Input height (e.g., `"200px"`, `"10em"`) |
| `placeholder` | string | Placeholder text |
| `default_value` | string | Default value |
| `min_length` | number | Minimum character count |
| `max_length` | number | Maximum character count |

### WYSIWYG Editor (ext_type: 6, type: "wysiwyg")

Rich text editor.

```json
{
  "ext_title": "Article Body",
  "ext_type": 6,
  "type": "wysiwyg",
  "required": true,
  "searchable": true,
  "width": "100%",
  "height": "400px",
  "output_format": "html"
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `width` | string | Editor width |
| `height` | string | Editor height |
| `toolbar` | boolean | Use simplified toolbar |
| `use_font_size_px` | boolean | Specify font sizes in pixels |
| `use_magicline` | boolean | Enable magic line feature |
| `use_markdown` | boolean | Enable Markdown input mode |
| `output_format` | string | Output format: `"html"` or `"markdown"` |
| `custom_css` | string | Custom CSS applied inside the editor |
| `resource` | string | Resource path for file uploads |
| `auto_use_iframely` | boolean | Use Iframely auto-embedding |
| `auto_use_token` | boolean | Auto-use authentication token |
| `default_value` | string | Default HTML value |
| `customColors` | string | Custom color settings |
| `largeColorPalette` | boolean | Use large color palette |
| `removePlugins` | string | Plugins to disable |
| `placeholders` | string | Placeholder settings |

### Select Box (ext_type: 2, type: "select")

Single-choice field (dropdown or radio buttons). **`options` is required**.

```json
{
  "ext_title": "Category",
  "ext_type": 2,
  "type": "select",
  "required": true,
  "options": [
    { "key": "news", "val": "News", "default": true },
    { "key": "blog", "val": "Blog" },
    { "key": "event", "val": "Event" }
  ],
  "use_radio": false
}
```

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `options` | array | Yes | List of choices (minimum 1) |
| `options[].key` | string | Yes | Internal value of the option |
| `options[].val` | string | Yes | Display text of the option |
| `options[].default` | boolean | No | Whether this is the default selection |
| `use_radio` | boolean | No | Display as radio buttons instead of dropdown |
| `radio_separator` | string | No | Separator between radio buttons |

### Checkbox (ext_type: 5, type: "checkbox")

Multiple-choice checkbox field. **`options` is required**.

```json
{
  "ext_title": "Tags",
  "ext_type": 5,
  "type": "checkbox",
  "options": [
    { "key": "important", "val": "Important" },
    { "key": "featured", "val": "Featured", "default": true },
    { "key": "archived", "val": "Archived" }
  ],
  "use_multiselect": false
}
```

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `options` | array | Yes | List of choices (minimum 1) |
| `options[].key` | string | Yes | Internal value of the option |
| `options[].val` | string | Yes | Display text of the option |
| `options[].default` | boolean | No | Whether this is selected by default |
| `use_multiselect` | boolean | No | Use multi-select widget instead of checkboxes |
| `checkbox_separator` | string | No | Separator between checkboxes |

### Boolean (ext_type: 36, type: "bool")

Boolean (ON/OFF) toggle field. Displayed as a checkbox.

```json
{
  "ext_title": "Published",
  "ext_type": 36,
  "type": "bool",
  "default_value": "false"
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `default_value` | string | Default value: `"true"`, `"false"`, or `""` |

### Image Upload (ext_type: 4, type: "image")

Image upload field.

```json
{
  "ext_title": "Main Image",
  "ext_type": 4,
  "type": "image",
  "required": true,
  "extensions": ["jpg", "jpeg", "png", "gif", "webp"],
  "file_size": "5"
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `extensions` | string[] | Allowed image file extensions |
| `file_size` | string | Maximum file size in MB |
| `ext_no_image_explain` | boolean | Hide the image description field |

### File Upload (ext_type: 9, type: "file")

File upload field.

```json
{
  "ext_title": "Attachment",
  "ext_type": 9,
  "type": "file",
  "file_type": ["pdf", "doc", "docx", "xlsx"],
  "file_size": "10"
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `file_type` | string[] | Allowed file extensions |
| `file_size` | string | Maximum file size in MB |
| `ext_no_file_name` | boolean | Hide the file name field |

### Number (ext_type: 35, type: "number")

Numeric input field.

```json
{
  "ext_title": "Price",
  "ext_type": 35,
  "type": "number",
  "required": true,
  "searchable": true,
  "min": 0,
  "max": 1000000,
  "number_type": "integer"
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `min` | number | Minimum value |
| `max` | number | Maximum value |
| `number_type` | string | Number type: `"integer"` (integers only) |

### Date (ext_type: 8, type: "date")

Date/datetime picker field.

```json
{
  "ext_title": "Publish Date",
  "ext_type": 8,
  "type": "date",
  "required": true,
  "add_time": true,
  "placeholder": "YYYY-MM-DD"
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `placeholder` | string | Placeholder text |
| `default_value` | string | Default value (supports strtotime format) |
| `add_time` | boolean | Include time picker |

### Link (ext_type: 7, type: "link")

URL input field.

```json
{
  "ext_title": "External Link",
  "ext_type": 7,
  "type": "link",
  "type_limitation": "url"
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `type_limitation` | string | Validation type: `"url"` or `"regex"` |
| `regex` | string | Regex pattern (when type_limitation is `"regex"`) |

### Relation (ext_type: 20, type: "relation")

Reference to other records. **`module` is required**.

```json
{
  "ext_title": "Related Articles",
  "ext_type": 20,
  "type": "relation",
  "module": "topics",
  "group_id": "1",
  "self_only": false
}
```

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `module` | string | Yes | Module to relate to: `"topics"`, `"member"`, `"inquiry"` |
| `group_id` | string | No | TopicsGroup ID (comma-separated for multiple) |
| `contents_type` | string | No | Category ID (comma-separated for multiple) |
| `has_permissions` | string | No | Apply permission settings |
| `self_only` | boolean | No | Show only records created by the current user |
| `secure_off` | boolean | No | Disable security checks |
| `order` | string | No | Sort order |

### Location (ext_type: 11, type: "location")

Geolocation field (Google Maps integration).

```json
{
  "ext_title": "Store Location",
  "ext_type": 11,
  "type": "location",
  "default_location": {
    "lat": 35.6762,
    "lng": 139.6503,
    "address": "Shibuya, Tokyo"
  }
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `default_location` | object | Default location |
| `default_location.lat` | number | Latitude |
| `default_location.lng` | number | Longitude |
| `default_location.address` | string | Address |

### JSON (ext_type: 28, type: "json")

JSON data input field.

```json
{
  "ext_title": "Metadata",
  "ext_type": 28,
  "type": "json",
  "width": "100%",
  "height": "300px",
  "default_value": "{}"
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `width` | string | Input width |
| `height` | string | Input height |
| `default_value` | string | Default JSON value |

### Table (ext_type: 10, type: "table")

Table input field.

```json
{
  "ext_title": "Specifications",
  "ext_type": 10,
  "type": "table",
  "rows": 5,
  "cols": 3,
  "cells": [
    { "key": "0_0", "val": "Property" },
    { "key": "0_1", "val": "Value" },
    { "key": "0_2", "val": "Notes", "is_locked": true }
  ]
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `rows` | number | Number of rows |
| `cols` | number | Number of columns |
| `cells` | array | Cell configuration |
| `cells[].key` | string | Cell position key (e.g., `"row_col"`) |
| `cells[].val` | string | Default cell value |
| `cells[].is_locked` | boolean | Make cell read-only |
| `cells[].is_separator` | boolean | Whether this is a separator row |

### HTML (ext_type: 21, type: "html")

Raw HTML code input field.

```json
{
  "ext_title": "Custom HTML",
  "ext_type": 21,
  "type": "html",
  "width": "100%",
  "height": "300px",
  "allow_all_tags": true
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `width` | string | Input width |
| `height` | string | Input height |
| `default_value` | string | Default HTML value |
| `allow_all_tags` | boolean | Allow all HTML tags |
| `dont_use_editor` | boolean | Use plain text editor |

### Counter (ext_type: 34, type: "counter")

Auto-increment counter. Used for sequential numbers (e.g., receipt numbers). Values are assigned automatically.

```json
{
  "ext_title": "Receipt Number",
  "ext_type": 34,
  "type": "counter",
  "searchable": true
}
```

Only common properties are available for this field type.

### Block Editor (ext_type: 38, type: "block_editor")

Block-based content editor.

```json
{
  "ext_title": "Page Content",
  "ext_type": 38,
  "type": "block_editor",
  "allowed_blocks": ["paragraph", "heading", "image", "list"]
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `default_value` | string | Default value |
| `allowed_blocks` | string[] | List of allowed block types |

### Autocomplete (ext_type: 13, type: "textauto")

Text field with autocomplete functionality.

```json
{
  "ext_title": "Author Name",
  "ext_type": 13,
  "type": "textauto",
  "topics_group_id": "1",
  "field": "ext_col_01"
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `topics_group_id` | string | Source TopicsGroup ID for suggestions |
| `field` | string | Field name to display as suggestions |
| `placeholder` | string | Placeholder text |
| `default_value` | string | Default value |

### File Storage Fields

#### Amazon S3 File (ext_type: 27, type: "s3file")

```json
{
  "ext_title": "S3 File",
  "ext_type": 27,
  "type": "s3file",
  "file_type": ["pdf", "zip"],
  "file_size": "50"
}
```

#### Google Cloud Storage File (ext_type: 33, type: "gcsfile")

```json
{
  "ext_title": "GCS File",
  "ext_type": 33,
  "type": "gcsfile",
  "file_type": ["pdf", "zip"],
  "file_size": "50"
}
```

#### File Manager (ext_type: 30, type: "filemanager")

```json
{
  "ext_title": "File Manager",
  "ext_type": 30,
  "type": "filemanager",
  "file_type": ["pdf", "doc"],
  "file_size": "20"
}
```

Shared parameters for file storage fields:

| Parameter | Type | Description |
|-----------|------|-------------|
| `file_type` | string[] | Allowed file extensions |
| `file_size` | string | Maximum file size in MB |

### Vimeo Video (ext_type: 31, type: "vimeo")

```json
{
  "ext_title": "Video",
  "ext_type": 31,
  "type": "vimeo",
  "file_size": "100"
}
```

### CSV Table (ext_type: 29, type: "csvtable")

```json
{
  "ext_title": "Master Data Selection",
  "ext_type": 29,
  "type": "csvtable",
  "csvtable_group_id": "1",
  "multiple": false
}
```

| Parameter | Type | Description |
|-----------|------|-------------|
| `csvtable_group_id` | string | CSV master group ID |
| `multiple` | boolean | Allow multiple selections |

### CSV Table Checkbox (ext_type: 37, type: "csvtable_checkbox")

```json
{
  "ext_title": "Master Data Multi-Select",
  "ext_type": 37,
  "type": "csvtable_checkbox",
  "csvtable_group_id": "1"
}
```

### API Integration (ext_type: 32, type: "api")

External API integration field. **`api_settings` is required**.

```json
{
  "ext_title": "External Data",
  "ext_type": 32,
  "type": "api",
  "api_settings": [
    {
      "title": "Product Search",
      "url": "https://api.example.com/products?q={query}",
      "path_to_list": "results",
      "display_format": "{name} - ${price}",
      "saved_format": "{id}",
      "preview_url": "https://example.com/products/{id}"
    }
  ],
  "dialog_title": "Select a Product"
}
```

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `api_settings` | array | Yes | List of API configurations |
| `api_settings[].title` | string | No | Title of the API config |
| `api_settings[].url` | string | No | API URL |
| `api_settings[].path_to_list` | string | No | Path to the list in the response |
| `api_settings[].display_format` | string | No | Display format template |
| `api_settings[].saved_format` | string | No | Saved value format |
| `api_settings[].preview_url` | string | No | Preview URL template |
| `dialog_title` | string | No | Popup dialog title |
| `on_select_hook` | string | No | Hook function name on selection |
| `on_save_hook` | string | No | Hook function name on save |
| `on_popup_hook` | string | No | Hook function name on popup open |

## Field Groups (Repeatable)

Field groups allow you to bundle multiple fields into a repeatable section.

### Group Structure

```json
{
  "group_nm": "Group Name (required)",
  "group_slug": "group-slug",
  "group_repetitions": 5,
  "fields": [
    // Fields inside the group (each field must have repetitions: 1)
  ]
}
```

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `group_nm` | string | Yes | Group display name |
| `group_slug` | string | No | Group slug for API |
| `group_repetitions` | number | No | Number of allowed repetitions (default: 1, minimum: 1) |
| `fields` | array | Yes | Array of fields in the group (minimum 1) |

**Important**: Fields inside a group must have `repetitions: 1`.

### Group Example

```json
{
  "group_nm": "Product Variations",
  "group_slug": "product-variation",
  "group_repetitions": 10,
  "fields": [
    {
      "ext_title": "Color",
      "ext_type": 0,
      "type": "text",
      "repetitions": 1,
      "required": true
    },
    {
      "ext_title": "Size",
      "ext_type": 2,
      "type": "select",
      "repetitions": 1,
      "options": [
        { "key": "S", "val": "S" },
        { "key": "M", "val": "M" },
        { "key": "L", "val": "L" }
      ]
    },
    {
      "ext_title": "Price",
      "ext_type": 35,
      "type": "number",
      "repetitions": 1,
      "min": 0
    },
    {
      "ext_title": "Image",
      "ext_type": 4,
      "type": "image",
      "repetitions": 1,
      "extensions": ["jpg", "png", "webp"]
    }
  ]
}
```

## Practical Examples

> **Reminder**: These examples use `type` values that were correct at the time of writing. Always validate against the live Zod schema before sending to the MCP tool.

### Example 1: News Articles

```json
{
  "name": "News Articles",
  "description": "Content structure for a news website",
  "fields": [
    {
      "ext_title": "Subtitle",
      "ext_type": 0,
      "type": "text",
      "searchable": true,
      "max_length": 200
    },
    {
      "ext_title": "Category",
      "ext_type": 2,
      "type": "select",
      "required": true,
      "options": [
        { "key": "politics", "val": "Politics" },
        { "key": "economy", "val": "Economy" },
        { "key": "sports", "val": "Sports" },
        { "key": "entertainment", "val": "Entertainment" }
      ]
    },
    {
      "ext_title": "Main Image",
      "ext_type": 4,
      "type": "image",
      "required": true,
      "extensions": ["jpg", "jpeg", "png", "webp"],
      "file_size": "5"
    },
    {
      "ext_title": "Article Body",
      "ext_type": 6,
      "type": "wysiwyg",
      "required": true,
      "height": "500px"
    },
    {
      "ext_title": "Related Articles",
      "ext_type": 20,
      "type": "relation",
      "module": "topics"
    }
  ]
}
```

### Example 2: Product Catalog

```json
{
  "name": "Products",
  "description": "Product catalog for an e-commerce site",
  "fields": [
    {
      "ext_title": "Product Code",
      "ext_type": 0,
      "type": "text",
      "required": true,
      "searchable": true,
      "max_length": 50
    },
    {
      "ext_title": "Price",
      "ext_type": 35,
      "type": "number",
      "required": true,
      "min": 0,
      "number_type": "integer"
    },
    {
      "ext_title": "Product Description",
      "ext_type": 6,
      "type": "wysiwyg",
      "height": "300px"
    },
    {
      "ext_title": "In Stock",
      "ext_type": 36,
      "type": "bool",
      "default_value": "true"
    },
    {
      "ext_title": "Tags",
      "ext_type": 5,
      "type": "checkbox",
      "options": [
        { "key": "new", "val": "New Arrival" },
        { "key": "sale", "val": "On Sale" },
        { "key": "recommended", "val": "Recommended" }
      ]
    },
    {
      "group_nm": "Product Images",
      "group_repetitions": 5,
      "fields": [
        {
          "ext_title": "Image",
          "ext_type": 4,
          "type": "image",
          "repetitions": 1,
          "extensions": ["jpg", "png", "webp"]
        },
        {
          "ext_title": "Caption",
          "ext_type": 0,
          "type": "text",
          "repetitions": 1
        }
      ]
    }
  ]
}
```

### Example 3: Event Management

```json
{
  "name": "Events",
  "description": "Event information management",
  "fields": [
    {
      "ext_title": "Start Date/Time",
      "ext_type": 8,
      "type": "date",
      "required": true,
      "add_time": true
    },
    {
      "ext_title": "End Date/Time",
      "ext_type": 8,
      "type": "date",
      "add_time": true
    },
    {
      "ext_title": "Venue Location",
      "ext_type": 11,
      "type": "location",
      "default_location": {
        "lat": 35.6762,
        "lng": 139.6503,
        "address": "Tokyo"
      }
    },
    {
      "ext_title": "Capacity",
      "ext_type": 35,
      "type": "number",
      "min": 1,
      "number_type": "integer"
    },
    {
      "ext_title": "Registration Number",
      "ext_type": 34,
      "type": "counter"
    },
    {
      "ext_title": "Details",
      "ext_type": 6,
      "type": "wysiwyg",
      "height": "400px"
    },
    {
      "ext_title": "Flyer",
      "ext_type": 9,
      "type": "file",
      "file_type": ["pdf"],
      "file_size": "10"
    }
  ]
}
```

## Important Notes

- `ext_type` and `type` must be specified as a correct pair (see the Field Type Reference table)
- `select` and `checkbox` types **require** `options` (at least one option)
- `relation` type **requires** `module`
- `api` type **requires** `api_settings`
- Fields inside field groups must have `repetitions: 1`
- `name` (content structure name) and each field's `ext_title` cannot be empty strings

## Related Skills

- `/kuroco-content-management` - Content CRUD operations
- `/kuroco-api-integration` - API integration patterns
