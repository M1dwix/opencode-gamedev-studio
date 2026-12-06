# Roblox_Studio MCP tools

All calls go through Code Mode: `tools["Roblox_Studio.<name>"]({ studio_id, ... })`.

`studio_id` comes from `list_roblox_studios()` and is required by every tool.

---

## Session

### `list_roblox_studios()`
No arguments. Returns `{ studios: [{ id, name }] }`. `name` is the place id or file name.
Confirm with the user when several are open before modifying a place.

### `get_studio_state({ studio_id })`
Returns current mode and available DataModels. Call before any `datamodel_type` tool.

### `start_stop_play({ studio_id, is_start })`
`true` starts the playtest, `false` stops and returns to Edit.

---

## Inspection

### `search_game_tree({ studio_id, datamodel_type, path?, instance_type?, keywords?, max_depth?, head_limit? })`
- `datamodel_type`: `"Edit" | "Client" | "Server"` (required)
- `path`: start node, e.g. `"Workspace"`, `"ServerScriptService"`. Case-sensitive.
- `instance_type`: `IsA()` check, case-sensitive. `"BasePart"`, `"BaseScript"`, `"GuiObject"`, `"Model"`, `"Folder"`
- `keywords`: name substring match, case-insensitive. Comma or space separated, OR semantics.
- `max_depth`: default 3, absolute max 10. Deeper nodes get `childSummary` + `unexploredChildCount`.
- `head_limit`: default 200.

### `inspect_instance({ studio_id, datamodel_type, path })`
`path` is not in the published signature but is required - dot notation, case-insensitive,
optional `game.` prefix. Returns all readable properties, attributes, children summary, and
`uniqueId`. Up to 20 matches; more than 20 returns the first 20 plus a `warning`.

### `get_console_output({ studio_id })`
Studio Output log. Primary evidence for whether a script errored at runtime.

---

## Scripts

### `script_search({ studio_id, query })`
Fuzzy match on script names. Max 10 results. No wildcards - `*` and `?` are literal.

### `script_grep({ studio_id, query })`
Literal or Luau pattern search over all script sources. Max 50 matches.

### `script_read({ studio_id, datamodel_type, target_file, should_read_entire_file?, start_line_one_indexed?, end_line_one_indexed_inclusive? })`
- `datamodel_type`: `"Edit"`
- `target_file`: full dot path, must already exist
- `should_read_entire_file` defaults to `true`. Set `false` with the line range for huge files.
- Output is `LINE_NUMBER→LINE_CONTENT`.

### `multi_edit({ studio_id, datamodel_type, file_path, edits, className? })`
- `datamodel_type`: `"Edit"`
- `className` required only when creating (`"Script"`, `"LocalScript"`, `"ModuleScript"`)
- `edits`: ordered array of `{ old_string, new_string, replace_all? }`, applied in sequence
- Creating: first edit with `old_string: ""` sets initial content
- Atomic - all or nothing. Match whitespace exactly.

---

## Scene construction

### `execute_luau({ studio_id, datamodel_type, code })`
The general tool. `datamodel_type` is `"Edit" | "Client" | "Server"`. `code` should
`return` a short summary string as evidence. Recipes in `luau-recipes.md`.

---

## AI content generation

All support `async: true` returning a `jobId`, polled with
`wait_job_finished({ studio_id, jobId, timeout? })` (default 600s).

### `generate_procedural_model({ studio_id, prompt, partNames?, segmentation?, attachedImageUri?, async? })`
Builds a `ProceduralModel` from primitive parts and inserts it into workspace itself. Use
for anything the user describes as procedural, parametric, attribute-driven, or "from this
image". `prompt` should be the user's own words and should name any tunable attributes they
mentioned. `attachedImageUri` comes from `store_image`. Do not interpret the image yourself.

### `generate_mesh({ studio_id, textPrompt, size?, maxTriangles?, partNames?, segmentation?, async? })`
- `size`: `{ x, y, z }` bounding volume to fit
- `maxTriangles`: 12 to 20000
- `segmentation`: omit or `"auto"` when the user did not mention parts; `"none"` for one
  piece; `"explicit"` requires `partNames` (max 8, comma string or JSON array)

### `generate_texture({ studio_id, textPrompt, instance_path?, hintImage? })`
Re-textures a MeshPart or Model in place. `instance_path` is resolved directly, so no live
Studio selection is needed. Without it, falls back to the current selection, which must be
exactly one MeshPart or Model.

### `segment_mesh({ studio_id, ... })`
Splits an existing mesh into named sub-parts as a sibling Model. Comma-separated part names,
max 5.

### `generate_material({ studio_id, materialDescription, materialId, baseMaterial, materialPattern?, async? })`
`baseMaterial` is a Roblox material name. Result gives `BaseMaterial` and `Name`; set both
`Material` and `MaterialVariant` on a BasePart to use it. `materialPattern` is `"Regular"`
or `"Organic"`.

---

## Assets

### `search_asset({ studio_id, query, scope?, assetType?, groupId?, groupName?, priceFilter?, minPriceCents?, maxPriceCents? })`
- `scope`: `"auto"` (default) waterfalls universe inventory → owning group → user → Creator
  Store; or `"creator_store"`, `"user"`, `"group"`, `"universe"`
- `assetType`: defaults to `'Model'`. Pass `"Image"` / `"Audio"` / etc. explicitly.
- `groupId`/`groupName` valid only with `scope: "group"`
- Every response includes `context` with `userId`, `universeId`, `isPublished`, `creatorType`,
  `creatorId`, `creatorName`. Use it to ground who owns what.

### `insert_asset({ studio_id, assetId, assetName?, assetType?, parentPath? })`
`assetName` should always be passed when known. `parentPath` defaults to workspace.
`"Image"` and `"Decal"` both insert as a Decal instance.

### `store_image({ studio_id, filePath })`
Local png/jpg/jpeg, max 5MB. Returns an `IMAGEID_<id>` URI for
`generate_procedural_model({ attachedImageUri })`.

### `upload_image({ studio_id, imagePaths })`
Batch local or http(s) paths to the Roblox Asset Server, returns path → assetId map.

---

## Playtest and input

### `user_keyboard_input({ studio_id, datamodel_type, actions })`
`datamodel_type`: `"Client"`. `actions`: ordered array of
`{ action: "keyDown"|"keyUp"|"keyPress"|"textInput"|"wait", key_code?, text_inputs?, instance_path?, wait_time_ms? }`.
`key_code` is a `Enum.KeyCode` name. `wait_time_ms` is 0 to 10000 and required for `wait`.

### `user_mouse_input({ studio_id, datamodel_type, actions })`
`datamodel_type`: `"Client"`. `actions`: ordered array of
`{ action: "moveTo"|"mouseButtonDown"|"mouseButtonUp"|"mouseButtonClick"|"scrollUp"|"scrollDown"|"wait", x?, y?, instance_path?, mouse_button?, wait_time_ms? }`.
`instance_path` overrides x/y. After the first step that sets a position, later steps may
omit x/y and reuse it.

### `character_navigation({ studio_id, datamodel_type, instance_path?, x?, y?, z?, speed_multiplier? })`
`datamodel_type`: `"Client"`. Either `instance_path` or all three of x/y/z.
`speed_multiplier` 0.1 to 10.0, default 1.0.

### `screen_capture({ studio_id, capture_id, camera_position?, look_at_position? })`
Requires a unique `capture_id` per call (`ScreenCapture_1`, `ScreenCapture_2`, ...).
With camera arguments the viewport camera is moved temporarily to frame the subject. The
image is returned to the model directly.

---

## Services

### `http_get({ studio_id, url, query?, context_lines?, return_full? })`
Allowed hosts only: `create.roblox.com/docs/reference/engine`, `/docs/cloud`,
`/docs/performance-optimization`, `/docs`, plus `github.com/Roblox/libmp`. Engine class
reference URLs must end in `.md` or be `llms.txt`. `query` is a case-insensitive literal
match that returns only matching sections with `context_lines` of surrounding context.

### `skill({ studio_id, skill_name })`
Returns a built-in playbook. One of `rbx-create-skill`, `rbx-debug`, `rbx-device-simulator-lua`,
`rbx-docs-search`, `rbx-perf-profiling`, `rbx-scene-analysis`, `rbx-unit-test`.
Invoke before improvising in that area.

### `subagent({ studio_id, subagent_type, description, task })`
`subagent_type`: `"explore"`, `"screen_capture"`, `"unit_test"`. One-shot - it cannot
take follow-up questions and cannot spawn its own subagents.
