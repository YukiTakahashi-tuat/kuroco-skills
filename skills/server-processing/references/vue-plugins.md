# Vue.js・テンプレート連携プラグイン

## 目次

- [rcms_vue_component](#rcms_vue_component) - Load and mount a Vue.js compon...
- [head_include](#head_include) - Queue a template file to be in...
- [headblock](#headblock) - Append content to the template...
- [headstart](#headstart) - Append content to the template...
- [bodyend](#bodyend) - Append content to the template...
- [bodystart](#bodystart) - Append content to the template...
- [rcms_include](#rcms_include) - Include a template file with R...
- [mng_plugin_wrapper](#mng_plugin_wrapper) - Load and render admin manageme...
- [include](#include) - テンプレートをインクルードします。
- [block](#block) - Replace a block with the same ...
- [function](#function) - 静的コンテンツで定義されたSmarty関数を実行します。
- [textformat](#textformat) - Format text with wrapping, ind...

---

## rcms_vue_component

Load and mount a Vue.js component within a Smarty template.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| name | String | Required | - | Component name or path (e.g., 'TopicsList', 'modules/topics/TopicsList') |
| config | String | Optional | - | Config name: 'rcms-mng' or 'mng-plugin' |
| vue_version | String | Optional | '2' | Vue version: '2' or '3' |
| props_data | Object | Optional | {} | Props to pass to the component |
| extra_props_data | Object | Optional | {} | Additional props merged with props_data |
| id | String | Optional | (auto) | Component mount point ID |
| var | String | Optional | - | Variable name to store the component ID |
| url | String | Optional | - | Custom URL to component bundle |
| keys | String | Optional | - | Manifest keys to load (semicolon-separated, supports globs) |
| prioritize | String | Optional | - | Prioritize matching keys containing this string |

### Return Value

HTML containing component mount point and JavaScript initialization code.

### Usage Example

```smarty
{rcms_vue_component config="rcms-mng" name="modules/topics/TopicsList"}
{rcms_vue_component config="rcms-mng" name="modules/topics/TopicsEdit" props_data=$props_data}
{rcms_vue_component name="page-one" url="/files/user/js/app" keys="page-one.*;common.*"}
```

### Notes

- Component ID auto-generated as rcms_vue_component_{random} if not specified
- Props are JSON-encoded and passed to the component
- Multiple components can be mounted on the same page


---

## head_include

Queue a template file to be included in the HTML head section.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| file | String | Required | - | Template file path to include |

### Return Value

Empty string. The file path is added to the _headinclude_ template variable array.

### Usage Example

```smarty
{if $show_calendar}
  {head_include file="common/calendar_scripts.html"}
{/if}
{head_include file="modules/topics/head_meta.html"}
```

### Notes

- Duplicate Prevention: Same file path will not be included twice
- Files are rendered in the order they were added
- Useful for component-based templates where head content varies by page


---

## headblock

Append content to the template's head section.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| priority | Integer | Optional | "" (empty) | Priority level. When set to any truthy value, content is stored with priority "1". |

### Return Value

Empty string. Content is assigned to a template variable for later rendering in the head.

### Usage Example

```smarty
{* Standard priority *}
{headblock}
  <meta name="description" content="Page description">
{/headblock}
{* Higher priority - renders before standard content *}
{headblock priority=1}
  <meta charset="UTF-8">
{/headblock}
```

### Notes

- Duplicate Prevention: Duplicate content (after trimming whitespace) will not be output.
- Storage Variables: Content is stored in _headblock_ (normal priority) or _headblock1_ (priority=1) template variables as arrays.
- Priority Behavior: When priority parameter is truthy, content goes to the priority queue.
- Empty Content: If content is empty/null, the function returns early without processing.
- Useful for adding meta tags, link tags, styles, or inline scripts to the head section.


---

## headstart

Append content to the template's head start section (just after the opening head tag).

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| priority | Integer | Optional | "" (empty) | Priority level. When set to any truthy value, content is stored with priority "1". |

### Return Value

Empty string. Content is assigned to a template variable for later rendering at head start.

### Usage Example

```smarty
{* Standard priority *}
{headstart}
  <link rel="stylesheet" href="/css/custom.css">
{/headstart}
{* Higher priority - renders before standard content *}
{headstart priority=1}
  <meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
{/headstart}
```

### Notes

- Duplicate Prevention: Duplicate content (after trimming whitespace) will not be output.
- Storage Variable: Content is stored in _headstart_ template variable as an array (note: priority parameter exists but storage uses single variable name regardless).
- Priority Behavior: When priority parameter is truthy, it's noted but storage variable remains _headstart_.
- Empty Content: If content is empty/null, the function returns early without processing.
- Content is rendered at the very beginning of the head section
- Useful for critical CSS, character encoding declarations, or early-loading resources that should appear first


---

## bodyend

Append content to the template's body end section (just before the closing body tag).

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| priority | Integer | Optional | "" (empty) | Priority level. When set to any truthy value, content is stored with priority "1". |

### Return Value

Empty string. Content is assigned to a template variable for later rendering.

### Usage Example

```smarty
{* Standard priority *}
{bodyend}
  <script>console.log('End of body');</script>
{/bodyend}
{* Higher priority - renders before standard content *}
{bodyend priority=1}
  <script>console.log('Priority content');</script>
{/bodyend}
```

### Notes

- Duplicate Prevention: Duplicate content (after trimming whitespace) will not be output.
- Storage Variables: Content is stored in _bodyend_ (normal priority) or _bodyend1_ (priority=1) template variables as arrays.
- Priority Behavior: When priority parameter is truthy, content goes to the priority queue (_bodyend1_).
- Empty Content: If content is empty/null, the function returns early without processing.


---

## bodystart

Append content to the template's body start section (just after the opening body tag).

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| priority | Integer | Optional | "" (empty) | Priority level. When set to any truthy value, content is stored with priority "1". |

### Return Value

Empty string. Content is assigned to a template variable for later rendering.

### Usage Example

```smarty
{* Standard priority *}
{bodystart}
  <div class="header">Site Header</div>
{/bodystart}
{* Higher priority - renders before standard content *}
{bodystart priority=1}
  <noscript>JavaScript is required</noscript>
{/bodystart}
```

### Notes

- Duplicate Prevention: Duplicate content (after trimming whitespace) will not be output.
- Storage Variables: Content is stored in _bodystart_ (normal priority) or _bodystart1_ (priority=1) template variables as arrays.
- Priority Behavior: When priority parameter is truthy, content goes to the priority queue.
- Empty Content: If content is empty/null, the function returns early without processing.


---

## rcms_include

Include a template file with RCMS resource path resolution. Provides site-specific template override capability.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| file | String | Required | - | Template file path to include |
| (any) | Mixed | Optional | - | Additional parameters passed as variables to included template |

### Return Value

Compiled Smarty include statement with resolved file path.

### Usage Example

```smarty
{* Basic include *}
{rcms_include file="management/header.html"}
{* Include with variables *}
{rcms_include file="common/navigation.html" active="home" show_search=true}
{* Include partial template *}
{rcms_include file="modules/topics/partials/topic_card.html" topic=$item}
```

### Notes

- This is a compiler plugin - resolved at template compile time, not runtime
- File path resolution happens once during compilation for performance
- All parameters except file are passed through to the included template
- Allows per-site template customization without modifying core templates
- Uses Smarty's native {include} tag after path resolution
- File path should be relative to template root directories


---

## mng_plugin_wrapper

Load and render admin management plugins in designated slots within admin templates.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| mng_plugins | Array | Required | - | Array of plugin configurations from admin settings |
| slot_name | String | Required | - | Target slot name for plugin placement |
| type | String | Required | - | Plugin type: 'vue' or 'css' |
| build_mode | String | Optional | - | Build mode: 'webpack' or empty for legacy |
| props_data | Object | Optional | {} | Additional props to pass to Vue plugins |
| is_loaded | String | Optional | 'is_loaded' | Variable name to track loading state |
| load_only | Boolean | Optional | false | Load assets without rendering mount point |

### Return Value

For type='vue': Vue component mount points. For type='css': link tags for CSS.

### Usage Example

```smarty
{mng_plugin_wrapper mng_plugins=$mng_plugins slot_name='head' type='css'}
{mng_plugin_wrapper mng_plugins=$mng_plugins slot_name='list_main_top' type='vue' build_mode='webpack'}
{assign_array var='props' values=''}
{append var='props' index='module_id' value=$id}
{mng_plugin_wrapper mng_plugins=$mng_plugins slot_name='edit_form' type='vue' build_mode='webpack' props_data=$props}
```

### Notes

- Plugins are filtered by slot_name before rendering
- Only plugins matching the specified type are processed
- is_loaded variable prevents duplicate asset loading


---

## include

テンプレートをインクルードします。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| file | String | Required | - | インクルードするテンプレートファイルパス |
| (additional) | any | Optional | - | インクルードしたテンプレートに渡す変数 |

### Return Value

インクルードしたテンプレートの出力が挿入されます。

### Usage Example

```smarty
{include file="/templates/header.html"}
{include file="/templates/item.html" item=$data}
```

### Notes

- 別のテンプレートファイルをインクルードします
- 追加パラメータはインクルードしたテンプレート内で使用できます


---

## block

Replace a block with the same name for an extending template (template inheritance).

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| name | String | Required | - | Block name identifier. The name is MD5 hashed internally for storage. |

### Return Value

The content inside the block. When used in nested contexts, content is assigned to a template variable _extened_block_{md5(name)}.

### Usage Example

```smarty
{* Parent template *}
{block name="content"}
  Default content
{/block}
{* Child template (inside {extend} block) *}
{block name="content"}
  Overridden content
{/block}
```

### Notes

- Used for template inheritance patterns
- Child templates can override parent template blocks by using the same block name inside an {extend} block
- When the tag stack depth is 1 (top level), content is printed directly
- When nested (inside extend blocks), content is stored in a template variable for later replacement
- Block names are stored using MD5 hash of the provided name


---

## function

静的コンテンツで定義されたSmarty関数を実行します。

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| name | String | Required | - | 関数名 |
| (additional) | any | Optional | - | 関数に渡す追加パラメータ |

### Return Value

定義された関数の戻り値が出力されます。

### Usage Example

```smarty
{function name="myFunction" param1="value1"}
```

### Notes

- 静的コンテンツで事前に定義された関数を呼び出します
- 追加パラメータは関数内で使用できます


---

## textformat

Format text with wrapping, indentation, and paragraph handling.

### Parameters

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| style | String | Optional | - | Predefined style: 'email' |
| indent | Integer | Optional | 0 | Number of chars to indent each line |
| indent_first | Integer | Optional | 0 | Additional indent for first line of paragraph |
| indent_char | String | Optional | " " | Character for indentation |
| wrap | Integer | Optional | 80 | Line wrap column |
| wrap_char | String | Optional | "\n" | Character for line wrapping |
| wrap_cut | Boolean | Optional | false | Cut words at wrap boundary |
| assign | String | Optional | - | Variable name to assign output |

### Return Value

Formatted text

### Usage Example

```smarty
{textformat wrap=40}
This is a long paragraph that will be
wrapped at 40 characters per line.
{/textformat}
{textformat style="email" indent=4}
Your quoted email content here.
{/textformat}
```

### Notes

- `style="email"` sets wrap=72 (leaves other parameters at their defaults)
- Blank lines (double newlines `\r\n\r\n` or `\n\n`) separate paragraphs
- `indent_first` adds indentation only to the first line of each paragraph (in addition to `indent`)
- `wrap_cut=true` forces break at exact wrap position, even in the middle of words
- Multiple whitespace within paragraphs is collapsed to single spaces
- Leading and trailing whitespace in paragraphs is trimmed
- Empty paragraphs are skipped
- If `assign` is specified, output is assigned to variable instead of returned
- Unknown attributes will trigger a Smarty error


---

