# フォーム・UIプラグイン

## 目次

- [fileupload](#fileupload) - File upload component supporti...
- [gcs_fileupload](#gcs_fileupload) - File upload component for Goog...
- [inquiry_input](#inquiry_input) - Replace placeholder comments i...
- [inquiry_input_required](#inquiry_input_required) - Conditionally display content ...
- [inquiry_block](#inquiry_block) - Insert a hidden MODE input int...
- [inquiry_options](#inquiry_options) - Generate form input elements f...
- [pager](#pager) - Generate pagination navigation...
- [editActionBox](#editActionBox) - Generate action buttons for co...
- [editTagsBox](#editTagsBox) - Generate a tag selection and e...
- [buttonbox](#buttonbox) - Decorate submit buttons in the...
- [group_select_box](#group_select_box) - Generate a member group select...
- [html_options](#html_options) - Generate HTML `<option>` eleme...
- [html_checkboxes](#html_checkboxes) - Generate HTML checkbox group f...
- [html_radios](#html_radios) - Generate HTML radio button gro...
- [html_select_date](#html_select_date) - Generate date selection dropdo...
- [html_select_time](#html_select_time) - Generate time selection dropdo...
- [html_table](#html_table) - Generate HTML table from array...
- [html_image](#html_image) - Generate HTML `<img>` tag with...
- [topics_options](#topics_options) - Generate form input elements f...
- [topics_ext](#topics_ext) - Output extension field data fr...
- [topics_extensions](#topics_extensions) - Retrieve and output multiple e...
- [ec_product_select_box](#ec_product_select_box) - Display a product selection bo...
- [ec_combination_list](#ec_combination_list) - Add a product combination list...

---

## fileupload

File upload component supporting both S3 and local file uploads with preview and delete functionality.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| id | String | Required | - | Upload identifier (sanitized for security) |
| sub_id | String | Optional | - | Sub-identifier for grouping |
| default | String | Optional | - | Default file URL/path for preview |
| default_L | String | Optional | (same as default) | Large version URL for lightbox preview |
| file_type | String | Optional | - | Allowed file extensions (e.g., 'jpg,png,gif') |
| hidden_nm | String | Required | - | Name for the hidden input storing the file path |
| max_file_size | Integer | Optional | (from RCMSConf) | Maximum file size in MB. Defaults to site's MAX_FILE_SIZE setting. |
| url | String | Required | - | Target upload URL/endpoint |
| multi | Boolean | Optional | false | Enable multiple file uploads. Passed as "true"/"false" to JavaScript. |
| is_primary | Integer | Optional | - | Primary language flag. Shows "Delete" or "Use primary language object" label. |
| is_deleted | Integer | Optional | 0 | If 1, pre-check the delete checkbox and hide upload area |
| file_title | String | Optional | - | jQuery selector for an input field to store file title |
| script_data | String | Optional | - | Additional script data for S3 uploads. @@temp_file_nm@@ is replaced with MD5 hash. |

### Return Value

HTML containing file preview area, file upload input fields, delete checkbox with label, and JavaScript initialization in bodyend.

### Usage Example

```smarty
{* Basic file upload *}
{fileupload id=1 url="/direct/jcdata/file_upload/width=%26height=%26file_type=jpg,jpeg,png,gif" default=$formData.photo_url1 hidden_nm='photo_url1' file_type='jpg'}
{/fileupload}
{* S3 upload with custom script data *}
{fileupload id="ext_01" url=$s3_upload_url default=$formData.file_url hidden_nm='ext_col_01' file_type='pdf' max_file_size=50 script_data=$script_data}
{/fileupload}
```

### Notes

- Returns false if database connection is unavailable or system error
- JavaScript is appended to _bodyend_ template variable
- Delete checkbox name uses format del_file_{id} with hyphen replacement for ext_col patterns
- Supports UTF-8 extended characters in URLs


---

## gcs_fileupload

File upload component for Google Cloud Storage using Flow.js for chunked, resumable uploads.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| id | String | Required | - | ext_col_id (2-digit padded string for admin) or unique identifier |
| hidden_nm | String | Required | - | Name for the hidden input storing the file URL |
| gcs_url | String | Required | - | GCS bucket upload URL (e.g., https://storage.googleapis.com/upload/storage/v1/b/{BUCKET}/o) |
| authorization | String | Required | - | Bearer token value for GCS authentication |
| caption_id | String | Required | - | ID of caption text field to store filename without extension |
| file_type | String | Optional | '' | Allowed file extensions, semicolon-separated (e.g., 'jpg;png;gif') |
| file_url | String | Optional | '' | Signed URL for existing file preview |
| tmpfile_name | String | Optional | - | Posted file URL to use if validation error occurs |
| is_deleted | Integer | Optional | 0 | If 1, pre-check the delete checkbox |
| multi | Integer | Optional | 0 | Allow multiple uploads (currently only single file supported) |
| max_file_size | Integer | Optional | 5120 (5GB) | Maximum upload size in MB |

### Return Value

HTML containing file preview area with image/video/file link support, file upload button with drag-and-drop support, progress bar for upload status, hidden input for file URL storage, and delete checkbox.

### Usage Example

```smarty
{gcs_fileupload id="01" hidden_nm="file" gcs_url="https://storage.googleapis.com/"|cat:$smarty.const.S3BUCKET authorization=$bearer_token caption_id="file_caption"}
{/gcs_fileupload}
```

### Notes

- Returns false if required parameters are missing or system error occurs
- GCS URL domain must pass RCMS_AWSClient::chkS3Domain() validation
- JavaScript is appended to _bodyend_ template variable
- Vimeo URLs starting with https://player.vimeo.com/ get iframe embed preview
- Delete checkbox name uses format del_file_{id} with hyphen replacement for ext_col patterns
- For MP4/MOV files and Vimeo URLs, the plugin initializes jwplayer for video preview


---

## inquiry_input

Replace placeholder comments in content with actual form values based on inquiry field configuration.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| inquiry_header | Object | Required | - | The inquiry header object from Inquiry::getHeader() |
| formData | Object | Required | - | Form data object containing submitted values |
| current_mode | String | Optional | - | Page display mode: "CONFIRM", "UPDATE", etc. |
| user_action_mode | String | Optional | - | User input action mode. Empty means use default value. |
| item | String | Required | - | Field property name (e.g., "email", "name", "ext_01") |
| default | String | Optional | '' | Default value when user hasn't submitted |
| placeholder | String | Optional | (from limit_item) | Placeholder text for input fields |

### Return Value

Content with placeholder comments replaced by actual values and form elements.

### Usage Example

```smarty
{inquiry_input item="email" inquiry_header=$inquiry_header formData=$formData current_mode="INPUT"}
  <input type="text" name="<!--q:name-->" value="<!--q:value-->" placeholder="<!--q:placeholder-->">
  <!--q:hidden-->
{/inquiry_input}
{* Multi-item field (e.g., name with first/last) *}
{inquiry_input item="name" inquiry_header=$inquiry_header formData=$formData}
  <input type="text" name="<!--q1:name-->" value="<!--q1:value-->">
  <input type="text" name="<!--q2:name-->" value="<!--q2:value-->">
{/inquiry_input}
```

### Notes

- Returns early if field is not enabled in user_profile (must be INQUIRY_PROFILE_ON or INQUIRY_PROFILE_REQUIRE)
- Returns early if selection field has no options configured
- Special handling for Facebook user info auto-fill (name, email)
- Supports USE_INQUIRY_EXT_JSONB mode for extended field storage
- Parameters can be inherited from parent inquiry_* blocks in the tag stack
- In CONFIRM mode, text inputs are replaced with their display value and hidden inputs are automatically generated


---

## inquiry_input_required

Conditionally display content based on whether an inquiry field is required.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| inquiry_header | Object | Required | - | The inquiry header object from Inquiry::getHeader() |
| formData | Object | Optional | - | Form data object (passed through for nested blocks) |
| current_mode | String | Optional | - | Current form mode (passed through for nested blocks) |
| item | String | Required | - | Field property name (e.g., "email", "name", "ext_01") |
| invert | Boolean | Optional | false | Invert the logic using XOR operation |

### Return Value

Returns the block content if the field is required (when invert is false). Returns the block content if the field is NOT required (when invert is true). Returns empty string if field doesn't exist or condition not met.

### Usage Example

```smarty
{* Show asterisk for required fields *}
{inquiry_input_required inquiry_header=$inquiry_header item="email"}
  <span class="required">*</span>
{/inquiry_input_required}
{* Show optional indicator for non-required fields *}
{inquiry_input_required inquiry_header=$inquiry_header item="phone" invert=true}
  <span class="optional">(Optional)</span>
{/inquiry_input_required}
```

### Notes

- Parameters can be inherited from parent inquiry_* blocks in the tag stack
- Returns early if inquiry_header is not provided (after checking tag stack)
- Returns early if item parameter is not provided
- Field must have user_profile set to INQUIRY_PROFILE_ON or INQUIRY_PROFILE_REQUIRE to be considered
- The invert parameter uses XOR operation for flexible conditional logic
- Commonly used to show/hide required field indicators (* marks)


---

## inquiry_block

Insert a hidden MODE input into forms within the content, enabling form flow control for inquiry submissions.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| inquiry_header | Object | Required | - | The inquiry header object obtained from Inquiry::getHeader() |
| current_mode | String | Optional | - | Current form mode. When set, triggers MODE injection. Values: "INPUT", "CONFIRM", etc. |
| formData | Object | Optional | - | Form data object (passed through for nested blocks) |

### Return Value

The content with injected hidden MODE input. If current_mode is set and a <form> tag is found, adds hidden MODE input.

### Usage Example

```smarty
{inquiry_block inquiry_header=$inquiry_header current_mode="INPUT" formData=$data}
  <form method="post" action="/inquiry/">
    {* Form fields *}
  </form>
{/inquiry_block}
```

### Notes

- Returns false if database connection is unavailable or system error (PAGE_NOTICE_KEY == "SYS_ERR")
- Returns early if inquiry_header is not provided
- The MODE value is always "SEND" when injected (next step in form flow)
- Works with the inquiry module's multi-step form handling system
- Supports form flow: INPUT -> SEND (hidden field triggers next step)
- Empty content returns early without processing


---

## inquiry_options

Generate form input elements for inquiry field options (radio, checkbox, select, date, prefecture, matrix fields).

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| item | String | Required | - | Field property name (e.g., 'gender', 'ext_01') |
| inquiry_header | Object | Required | - | Inquiry header object from Inquiry::getHeader() |
| formData | Object | Optional | - | Form data object with submitted values |
| current_mode | String | Optional | - | Form mode: 'INPUT', 'CONFIRM', 'UPDATE' |
| default | String/Array | Optional | - | Default selected value(s) |
| exclude | String/Array | Optional | - | Option values to exclude |
| class | String | Optional | - | CSS class for the input elements |
| id | String | Optional | - | ID attribute for the container |
| separator | String | Optional | ', ' | Separator for CONFIRM mode display |
| msg_no_select | String | Optional | - | Text for empty/default option in select boxes |

### Return Value

HTML string containing the appropriate form elements based on field type.

### Usage Example

```smarty
{inquiry_options item="gender" inquiry_header=$inquiry_header formData=$formData}
{inquiry_options item="category" inquiry_header=$inquiry_header msg_no_select="Please select..."}
{inquiry_options item="interests" inquiry_header=$inquiry_header class="form-check-input"}
```

### Notes

- Returns early if field is not enabled (user_profile must be ON or REQUIRE)
- In CONFIRM mode, options display as text instead of inputs
- Parameters can be inherited from parent inquiry_* blocks


---

## pager

Generate pagination navigation links for list pages.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| info | Array | Required | - | Pagination information array from controller |
| msg | String | Optional | - | Message to display when totalCnt is 0 |

### Return Value

HTML string containing pagination navigation elements.

### Usage Example

```smarty
{pager info=$pageInfo}
{pager info=$pageInfo msg="No results found."}
{if $topics_list}
  {foreach $topics_list as $topic}
    <article>{$topic.subject}</article>
  {/foreach}
  {pager info=$pageInfo}
{/if}
```

### Notes

- Returns empty string if info is not provided or empty
- Returns msg content when totalCnt is 0
- Page links preserve existing URL parameters via param
- Translation keys used for link text (First, Previous, Next, Last)


---

## editActionBox

Generate action buttons for content editing forms (insert/update/delete/preview/draft/approve/reject).

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| docmeta | Object | Required | - | Document metadata object with permissions and state |
| confirmMessage | String | Optional | (translated) | General confirmation message |
| confirmDeleteMessage | String | Optional | (translated) | Delete action confirmation message |
| confirmAcceptMessage | String | Optional | (translated) | Approval action confirmation message |
| confirmRejectMessage | String | Optional | (translated) | Rejection action confirmation message |
| onDeleteHandler | String | Optional | - | Custom JavaScript for delete button onClick |
| onUpdateHandler | String | Optional | - | Custom JavaScript for update button onClick |
| onInsertHandler | String | Optional | - | Custom JavaScript for insert button onClick |
| nouse_preview | Integer | Optional | 0 | Set to 1 to hide preview button |
| button_enable_events | Array/String | Optional | - | Event names to wait for before enabling buttons |
| custom_btn | String | Optional | - | Additional custom button HTML to include |

### Return Value

HTML containing action buttons appropriate for the current context with permission-based visibility, workflow state handling, confirmation dialogs, and form submission handling.

### Usage Example

```smarty
{* Basic action box *}
<form method="post">
  {* Form fields *}
  {editActionBox docmeta=$docmeta}
  {/editActionBox}
</form>
{* Without preview button *}
{editActionBox docmeta=$docmeta nouse_preview=1}
{/editActionBox}
{* With custom delete confirmation *}
{editActionBox docmeta=$docmeta confirmDeleteMessage="Are you sure you want to permanently delete this item?"}
{/editActionBox}
```

### Notes

- Returns early if database unavailable or system error
- Buttons are disabled until page fully loads
- Uses translation keys for button labels
- Confirmation messages use translation keys by default
- Custom handlers should return false to prevent submission
- Block content is appended to the button container
- Draft button appears for topics, csvtable, zipfile, and tag modules


---

## editTagsBox

Generate a tag selection and editing interface for admin content forms.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| docmeta | Object | Required | - | Document metadata object containing module configuration |
| tag_relation | Array | Optional | - | Currently selected tag relations from formData |
| chk_open_flg | Integer | Optional | 1 | Filter to show only published tags (1) or all tags (0) |

### Return Value

HTML containing tag category panels, selectable tag list with checkboxes, search/filter functionality, selected tags display, and hidden inputs for form submission.

### Usage Example

```smarty
{* Basic tag editor *}
{editTagsBox docmeta=$docmeta tag_relation=$formData.tag_relation}
{/editTagsBox}
{* Show all tags including unpublished *}
{editTagsBox docmeta=$docmeta tag_relation=$formData.tag_relation chk_open_flg=0}
{/editTagsBox}
```

### Notes

- Returns early if database connection unavailable
- Returns early if system error (PAGE_NOTICE_KEY == "SYS_ERR")
- Block content is typically empty (interface is self-contained)
- Tags are grouped by category for easier navigation
- Supports tag search/filtering for large tag lists
- chk_open_flg=1 hides unpublished tags from selection
- Works with any module that supports tagging (topics, member, etc.)


---

## buttonbox

Decorate submit buttons in the admin/management interface with a Bootstrap card layout.

### Return Value

Button HTML decorated with a card layout using Bootstrap classes.

### Usage Example

```smarty
{buttonbox}
  <button type="submit" id="submit-btn">Submit</button>
  <button type="button">Cancel</button>
{/buttonbox}
```

### Notes

- ID Preservation: If a button has an id attribute, the wrapping <div class="col-auto"> will receive that ID instead.
- Auto-wrapping: Each <button> element is automatically wrapped in a <div class="col-auto"> container.
- Empty Content: If content is empty/null, the function returns early without processing.
- CSS Classes: Uses Bootstrap 5 compatible classes (card, card-sm, bg-secondary-soft, border, row, col-auto, gx-2, gx-md-3).
- Designed for use in admin interface templates to provide consistent styling for action button groups.


---

## group_select_box

Generate a member group selection interface with multiple or single selection support.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| group_list | Array | Required | - | Array of group options [id => name, ...] |
| box_element_id | String | Optional | "group_select_box" | Unique ID suffix for the element |
| group_input_name | String | Optional | "group_id" | Name attribute for form input(s) |
| selected_group | Array | Optional | [] | Pre-selected group ID(s) |
| select_mode | String/Integer | Optional | "multi" | "single" or "1" for single selection |
| all_notlogin_members_flg | Integer | Optional | 0 | Include "All non-logged-in members" option |
| all_login_members_flg | Integer | Optional | 0 | Include "All logged-in members" option |
| att_* | Mixed | Optional | - | Custom HTML attributes (prefix with "att_") |

### Return Value

HTML containing group selection list (checkboxes or radio buttons), select all/none controls (multi-select mode), special member type options (if enabled), and hidden inputs for form submission.

### Usage Example

```smarty
{* Multi-select group box *}
{group_select_box
  group_list=$group_list
  box_element_id="editable_groups"
  group_input_name="editable_group[]"
  selected_group=$formData.editable_group
}
{/group_select_box}
{* Single selection *}
{group_select_box
  group_list=$group_list
  box_element_id="target_group"
  group_input_name="target_group_id"
  selected_group=$formData.target_group_id
  select_mode="single"
}
{/group_select_box}
```

### Notes

- Returns early if database unavailable or system error
- Block content can be used for custom content within the box
- Multiple boxes on same page require unique box_element_id
- Input name should end with [] for multi-select mode
- When all_login_members_flg=1, adds option with ID 0 for "All logged-in members"
- When all_notlogin_members_flg=1, adds option with ID -1 for "Non-logged-in members (guests)"


---

## html_options

Generate HTML `<option>` elements for select dropdowns.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| values | Array | Conditional | - | Array of option values. Either `values`+`output` OR `options` required |
| output | Array | Conditional | - | Array of option labels. Either `values`+`output` OR `options` required |
| options | Array | Optional | - | Alternative: associative array (value => label) |
| selected | Mixed | Optional | [] | Pre-selected value(s) |
| name | String | Optional | - | If provided, wraps in `<select>` element |
| hidden_keywords | Array | Optional | - | Associative array of hidden keywords (value => keyword) for data attributes |

### Return Value

HTML `<option>` elements (or complete `<select>` if name is provided)

### Usage Example

```smarty
<select name="country">
  {html_options options=$countries selected=$user_country}
</select>
{html_options values=$ids output=$names selected=$current name="item_id"}
{* With hidden keywords for search filtering *}
{html_options options=$items selected=$selected hidden_keywords=$keywords}
```

### Notes

- Nested arrays in `options` create `<optgroup>` elements automatically
- `selected` can be single value or array (values are converted to strings for comparison)
- Values and output arrays must match in length
- With `name`, generates complete `<select name="...">...</select>` element
- `hidden_keywords` adds `data-rcms-hidden-keyword` attribute to options for search functionality
- Each `<option>` includes both `label` and `value` attributes
- Extra attributes (e.g., `class`, `id`) are added to the `<select>` element
- Returns empty string if neither `options` nor `values` is provided


---

## html_checkboxes

Generate HTML checkbox group from array data.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| name | String | Optional | 'checkbox' | Input name attribute |
| values | Array | Conditional | - | Array of values. Either `values`+`output` OR `options` required |
| output | Array | Conditional | - | Array of labels. Either `values`+`output` OR `options` required |
| options | Array | Optional | - | Alternative: associative array (value => label) |
| selected | Mixed | Optional | - | Pre-selected value(s) (alias: `checked`) |
| checked | Mixed | Optional | - | Alias for `selected` |
| separator | String | Optional | '' | HTML between checkboxes |
| labels | Boolean | Optional | true | Wrap with `<label>` tags |
| input_class_name | String | Optional | '' | CSS class for `<input>` elements |
| label_class_name | String | Optional | '' | CSS class for `<label>` elements |
| assign | String | Optional | - | Assign array instead of output |

### Return Value

HTML checkbox elements (joined with newlines), or assigns array to variable

### Usage Example

```smarty
{html_checkboxes name="colors" options=$color_options selected=$user_colors separator="<br>"}
{html_checkboxes name="items" values=$item_ids output=$item_names selected=$selected_items}
{html_checkboxes name="features" options=$features input_class_name="form-check-input" label_class_name="form-check-label"}
```

### Notes

- Name automatically gets `[]` suffix for array submission
- `selected` (or `checked`) can be single value or array - values are converted to strings for comparison
- Uses `smarty_function_escape_special_chars()` for value and name attributes
- Extra attributes passed through to HTML (e.g., `class`, `id`, `disabled`)
- The deprecated `checkboxes` attribute triggers a warning; use `options` instead
- Invalid characters in class names are replaced with underscores (`_`)
- Returns empty string if neither `options` nor `values` is provided


---

## html_radios

Generate HTML radio button group from array data.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| name | String | Optional | 'radio' | Input name attribute |
| values | Array | Conditional | - | Array of values. Either `values`+`output` OR `options` required |
| output | Array | Conditional | - | Array of labels. Either `values`+`output` OR `options` required |
| options | Array | Optional | - | Alternative: associative array (value => label) |
| selected | String | Optional | - | Pre-selected value (alias: `checked`) |
| checked | String | Optional | - | Alias for `selected` |
| separator | String | Optional | '' | HTML between radios |
| labels | Boolean | Optional | true | Wrap with `<label>` tags |
| label_ids | Boolean | Optional | false | Add `for` and `id` attributes to labels/inputs |
| input_class_name | String | Optional | 'form-check-input' | CSS class for `<input>` elements |
| label_class_name | String | Optional | null | CSS class for `<label>` elements |
| assign | String | Optional | - | Assign array instead of output |

### Return Value

HTML radio button elements (joined with newlines), or assigns array to variable

### Usage Example

```smarty
{html_radios name="gender" options=$gender_options selected=$user_gender separator="<br>"}
{html_radios name="size" values=$sizes output=$size_labels selected="medium"}
{html_radios name="status" options=$statuses label_ids=true input_class_name="custom-radio" label_class_name="custom-label"}
```

### Notes

- Only one value can be selected (unlike checkboxes)
- `selected` (or `checked`) cannot be an array; triggers warning if array is passed
- Uses `smarty_function_escape_special_chars()` for value and name attributes
- Default `input_class_name` is 'form-check-input' (Bootstrap compatible)
- The deprecated `radios` attribute triggers a warning; use `options` instead
- When `label_ids=true`, IDs are generated as `{name}_{value}` with invalid characters replaced by underscores
- Invalid characters in class names are replaced with underscores (`_`)
- Extra attributes passed through to HTML (e.g., `disabled`, `required`)
- Returns empty string if neither `options` nor `values` is provided


---

## html_select_date

Generate date selection dropdowns (year, month, day).

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| prefix | String | Optional | "Date_" | Prefix for field names |
| time | Mixed | Optional | current time | Date value (timestamp or YYYY-MM-DD) |
| start_year | String/Int | Optional | current year | Starting year (supports +N or -N) |
| end_year | String/Int | Optional | current year | Ending year (supports +N or -N) |
| display_days | Boolean | Optional | true | Show day dropdown |
| display_months | Boolean | Optional | true | Show month dropdown |
| display_years | Boolean | Optional | true | Show year dropdown |
| month_format | String | Optional | "%B" | strftime format for month names |
| month_value_format | String | Optional | "%m" | Format for month values |
| day_format | String | Optional | "%02d" | Format for day display |
| day_value_format | String | Optional | "%d" | Format for day values |
| year_as_text | Boolean | Optional | false | Use text input for year |
| reverse_years | Boolean | Optional | false | Years in descending order |
| field_array | String | Optional | null | Array name for fields |
| field_order | String | Optional | 'MDY' | Order of fields |
| field_separator | String | Optional | "\n" | Separator between fields |
| all_extra | String | Optional | null | Extra HTML for all fields |
| all_empty | String | Optional | null | Empty option text for all fields |
| day_size | Integer | Optional | null | Size attribute for day dropdown |
| month_size | Integer | Optional | null | Size attribute for month dropdown |
| year_size | Integer | Optional | null | Size attribute for year dropdown |
| day_extra | String | Optional | null | Extra HTML attributes for day dropdown |
| month_extra | String | Optional | null | Extra HTML attributes for month dropdown |
| year_extra | String | Optional | null | Extra HTML attributes for year dropdown |
| day_empty | String | Optional | null | Empty option text for day dropdown |
| month_empty | String | Optional | null | Empty option text for month dropdown |
| year_empty | String | Optional | null | Empty option text for year dropdown |

### Return Value

HTML select dropdowns for date selection

### Usage Example

```smarty
{html_select_date}
{html_select_date prefix="birth_" start_year="-100" end_year="-18"}
{html_select_date time=$user_date field_array="dob" field_order="DMY"}
{html_select_date display_years=false month_format="%m"}
```

### Notes

- Accepts various date formats: timestamp, YYYY-MM-DD, MySQL YYYYMMDDHHMMSS, or any `strtotime()`-parseable string
- Negative timestamps are supported (dates before 1970)
- start_year/end_year can use "+5" or "-10" syntax relative to current year
- Automatically adjusts year range to include provided date (unless explicitly set)
- Field names: `{prefix}Month`, `{prefix}Day`, `{prefix}Year`
- If `field_array` set: `{field_array}[{prefix}Month]`, etc.
- `all_empty` sets empty option text for all three fields at once
- `all_extra` adds HTML attributes to all select elements
- Extra attributes from unknown parameters are added to all select elements
- Uses `html_options` internally for generating option elements
- Field order characters: D=Day, M=Month, Y=Year (case-insensitive in field_order)


---

## html_select_time

Generate time selection dropdowns (hour, minute, second, meridian).

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| prefix | String | Optional | "Time_" | Prefix for field names |
| time | String/Int | Optional | current time | Time value (timestamp or string) |
| display_hours | Boolean | Optional | true | Show hour dropdown |
| display_minutes | Boolean | Optional | true | Show minute dropdown |
| display_seconds | Boolean | Optional | true | Show second dropdown |
| display_meridian | Boolean | Optional | true | Show AM/PM dropdown (only in 12-hour mode) |
| use_24_hours | Boolean | Optional | true | Use 24-hour format |
| minute_interval | Integer | Optional | 1 | Interval for minutes (e.g., 15) |
| second_interval | Integer | Optional | 1 | Interval for seconds |
| field_array | String | Optional | null | Array name for fields |
| all_extra | String | Optional | null | Extra HTML attributes for all fields |
| hour_extra | String | Optional | null | Extra HTML attributes for hour field |
| minute_extra | String | Optional | null | Extra HTML attributes for minute field |
| second_extra | String | Optional | null | Extra HTML attributes for second field |
| meridian_extra | String | Optional | null | Extra HTML attributes for meridian field |

### Return Value

HTML select dropdowns for time selection

### Usage Example

```smarty
{html_select_time}
{html_select_time use_24_hours=false minute_interval=15}
{html_select_time prefix="alarm_" time=$wake_time display_seconds=false}
{html_select_time field_array="meeting" display_meridian=false}
```

### Notes

- Uses `smarty_make_timestamp()` to parse time parameter
- Field names: `{prefix}Hour`, `{prefix}Minute`, `{prefix}Second`, `{prefix}Meridian`
- 12-hour mode: hours 1-12, 24-hour mode: hours 0-23
- All hour/minute/second values are zero-padded to 2 digits (e.g., "05", "12")
- Minute/second values are floored to nearest interval (not rounded)
- Meridian dropdown only displayed when `use_24_hours=false` AND `display_meridian=true`
- Meridian values: 'am' and 'pm' (lowercase), display: 'AM' and 'PM'
- Unknown parameters trigger a warning
- Uses `html_options` internally for generating option elements


---

## html_table

Generate HTML table from array of data.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| loop | Array | Required | - | Array of data to display |
| cols | Int/Array/String | Optional | 3 | Number of columns OR column names |
| rows | Integer | Optional | 3 | Number of rows |
| table_attr | String | Optional | 'border="1"' | Attributes for `<table>` tag |
| tr_attr | String/Array | Optional | '' | Attributes for `<tr>` (cycles) |
| th_attr | String/Array | Optional | '' | Attributes for `<th>` (cycles) |
| td_attr | String/Array | Optional | '' | Attributes for `<td>` (cycles) |
| trailpad | String | Optional | '&nbsp;' | Content for trailing empty cells |
| caption | String | Optional | '' | Table caption text |
| vdir | String | Optional | 'down' | Vertical direction: 'down' or 'up' |
| hdir | String | Optional | 'right' | Horizontal direction: 'right' or 'left' |
| inner | String | Optional | 'cols' | Loop direction: 'cols' or 'rows' |

### Return Value

Complete HTML `<table>` with data

### Usage Example

```smarty
{html_table loop=$data}
{html_table loop=$data cols=4}
{html_table loop=$data cols="Name,Email,Phone"}
{html_table loop=$data rows=5 tr_attr=$row_colors}
{html_table loop=$data cols=3 caption="User List"}
```

### Notes

- If `cols` is array/CSV, creates `<thead>` with `<th>` elements as column headers
- tr_attr/td_attr/th_attr cycle through array values for alternating styles (uses modulo)
- If only `rows` specified (not `cols`), `cols_count` is calculated as `ceil(loop_count/rows)`
- If only `cols` specified (not `rows`), `rows` is calculated as `ceil(loop_count/cols_count)`
- `vdir='up'` fills table from bottom to top
- `hdir='left'` fills table from right to left (also reverses column headers)
- `inner='rows'` fills column-by-column instead of row-by-row
- Missing `loop` parameter triggers a Smarty error
- Empty cells at the end are filled with `trailpad` content (default: `&nbsp;`)
- Table structure: `<table>`, optional `<caption>`, optional `<thead>`, `<tbody>` with rows


---

## html_image

Generate HTML `<img>` tag with automatic dimensions.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| file | String | Required | - | Image path |
| height | Integer | Optional | (auto) | Override height |
| width | Integer | Optional | (auto) | Override width |
| basedir | String | Optional | DOCUMENT_ROOT | Base directory for absolute paths |
| alt | String | Optional | '' | Alt text (HTML-escaped) |
| href | String | Optional | - | Wrap in link (alias: `link`) |
| link | String | Optional | - | Alias for `href` |
| path_prefix | String | Optional | '' | Prefix for src URL |
| dpi | Integer | Optional | - | DPI for scaling (Mac: 72, others: 96) |

### Return Value

HTML `<img>` tag (optionally wrapped in `<a>`)

### Usage Example

```smarty
{html_image file="/images/logo.png"}
{html_image file="photo.jpg" alt="Photo" width=200}
{html_image file="/images/icon.gif" href="/page/"}
{html_image file="/images/retina.png" dpi=144}
```

### Notes

- Automatically detects width/height using `getimagesize()` if not specified
- For absolute paths (starting with `/`), basedir is prepended for file access
- File must exist and be readable to get dimensions; triggers notice if not
- Security check performed when `$smarty->security` is enabled
- `dpi` parameter scales dimensions relative to default DPI (Mac: 72, others: 96)
- Supports extra HTML attributes (e.g., `class`, `id`, `style`)
- Extra attributes cannot be arrays (triggers notice)
- `href` or `link` wraps image in anchor tag: `<a href="..."><img .../></a>`


---

## topics_options

Generate form input elements for topics extension field options (select, radio, checkbox fields).

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| cid | String | Required | - | Extension field name (e.g., 'ext_col_01', 'ext_col_02') |
| topics_group_id | Integer | Required | - | Topics group ID for field configuration |
| formData | Object | Optional | - | Form data with current values |
| lang | String | Optional | - | Language code |
| default | String/Array | Optional | - | Default selected value(s) |
| exclude | String/Array | Optional | - | Option values to exclude |
| class | String | Optional | - | CSS class for input elements |
| enclosed_tag | String | Optional | - | HTML tag to wrap each option |
| msg_no_select | String | Optional | '---' | Placeholder text for empty selection |

### Return Value

HTML string containing the appropriate form elements.

### Usage Example

```smarty
{topics_options cid="ext_col_01" topics_group_id=$group_id formData=$formData}
{topics_options cid="ext_col_02" topics_group_id=1 msg_no_select="Select color..."}
{topics_options cid="ext_col_03" topics_group_id=1 class="form-check-input"}
```

### Notes

- Options are configured in Topics Group settings
- Uses extension column configuration for field type and options
- Field must be enabled in the topics group configuration


---

## topics_ext

Output extension field data from topics directly (without variable assignment). Deprecated - use assign_topics_ext instead.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| id | String/Integer | Required | - | Extension field ID (e.g., '01', '02') |
| ext_type | String | Required | - | Type of data to extract (value, url, url_L, title, key) |
| ext_columns | Array | Required | - | Extension columns array from topics data |
| ext_data | Object | Optional | - | Direct extension data |
| pieces | String | Optional | '/' | Separator for multiple values |

### Return Value

Outputs the extension data value directly to the template output.

### Usage Example

```smarty
<img src="{topics_ext ext_columns=$row.ext_columns id='01' ext_type='url'}">
<p>Author: {topics_ext ext_columns=$row.ext_columns id='02' ext_type='value'}</p>
```

### Notes

- DEPRECATED: Use assign_topics_ext instead for better conditional handling
- Kept for backward compatibility with legacy templates
- See assign_topics_ext documentation for full ext_type list


---

## topics_extensions

Retrieve and output multiple extension field values for a topic. Deprecated - use assign_topics_ext instead.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| ext_columns | Array | Required | - | Pre-loaded extension columns array |
| ext_col_nm | String | Optional | - | Extension column name |
| disp_no | Integer | Optional | 0 | Display number |
| info_type | String | Optional | 'value' | Information type (value, key, alt) |
| division_tag | String | Optional | '<br>' | Division tag for output |
| no_image | String | Optional | - | Value to return when no image |

### Return Value

Outputs extension field values directly to template.

### Usage Example

```smarty
{topics_extensions ext_columns=$topics.ext_columns}
```

### Notes

- DEPRECATED: Use assign_topics_ext instead for more control
- Kept solely for backward compatibility
- New development should use assign_topics_ext


---

## ec_product_select_box

Display a product selection box for EC cart module with topics group filtering and dynamic product loading.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| product_ids | Integer/Array/String | Optional | - | Product IDs to pre-select. Can be array, integer, or comma-separated string. |
| colspan | Integer | Optional | 1 | Number of table columns to span |
| premium_flg | Integer | Optional | 0 | If 1, show only premium products |
| topics_group_filter | Integer/Array/String | Optional | null | Filter products by topics_group_id. Can be array or comma-separated string. |
| single_select | Integer | Optional | 0 | If 1, force single product selection only (sets product_cnt=1) |
| title_txt | String | Optional | (translated) | Title text for the selection box. Defaults to /label/target_product translation. |
| disabled | Integer | Optional | 0 | If 1, disable all select boxes |
| main_id | String | Optional | "product_search_box" | ID prefix for all generated elements |
| name | String | Optional | "" | Name attribute for the select input. [] is appended automatically for multiple select. |
| check_dflg | Integer | Optional | 0 | When getting product topics group IDs, check delete flag |
| relation_csv_id | String | Optional | "" | CSV relation ID for JavaScript initialization |

### Return Value

HTML interface containing JavaScript initialization for product selection, topics group selector dropdown, product selector dropdown (populated dynamically via AJAX), and link to view selected product details.

### Usage Example

```smarty
{* Basic usage *}
{ec_product_select_box product_ids="1,2,3" title_txt="Select Product"}
  {* Optional content appears in first row *}
{/ec_product_select_box}
{* Single select with filter *}
{ec_product_select_box product_ids=$selected_id single_select=1 topics_group_filter="1,2"}
{/ec_product_select_box}
```

### Notes

- Returns false if database connection is unavailable or system error
- Product IDs can be duplicated when inventory linkage is enabled
- The "Add Product" button is hidden in single_select mode
- Hint text about empty selection deleting the entry is displayed
- All select boxes use Bootstrap multiselect styling


---

## ec_combination_list

Add a product combination list for a specific topics_id. Displays products associated with a topic and provides links to edit/add products.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| topics_id | Integer | Required | - | Target topics ID to get combinations for |
| q | String | Optional | "" | Optional query string suffix to append to product_id URLs (e.g., "&param=value") |
| topics_edit | Boolean | Optional | - | Show/hide topics within the topics_id (currently unused in implementation) |

### Return Value

HTML containing an unordered list of products with their combination names, links to edit each product, and a link to add new products.

### Usage Example

```smarty
{ec_combination_list topics_id=123 q="mode=edit"}
{/ec_combination_list}
```

### Notes

- Returns false if database connection is not available or closed, system error page is being displayed, EC module is not installed, or topics_id is empty.
- Used in EC (e-commerce) module for managing product variations
- Works with the topics system to associate products with combinations
- The "Add" link text is translated using /label/add translation key


---

