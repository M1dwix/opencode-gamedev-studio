---
name: Roblox Studio
description: Operate Roblox Studio through the Roblox_Studio MCP server. Use for any task that touches a live Roblox place - creating parts/models/scripts, inspecting the DataModel, playtesting, simulating input, capturing screenshots, debugging with breakpoints, profiling performance, or generating meshes and materials with AI. Also use when the user says "in Studio", "in the place", "in Roblox", or asks to verify something visually in Roblox.
---

# Roblox Studio via MCP

All tools live behind the `Roblox_Studio` MCP server and are called through Code Mode:
`tools["Roblox_Studio.<tool_name>"]({ ... })`.

Every call requires `studio_id`.

## Boot sequence

1. `list_roblox_studios()` - get `studio_id`. Several instances are often open. If more
   than one is returned, confirm with the user which one to touch before modifying anything.
2. `get_studio_state({ studio_id })` - learn which DataModels are available.
3. Only then start work.

## Mode discipline

`datamodel_type` is required by most tools and is the single most common failure.

| Mode | Available when | Notes |
| --- | --- | --- |
| `Edit` | Not playtesting | The persistent place. Creation, scripting, and structure all happen here. `Edit` is **rejected** while playing. |
| `Server` | Playtesting | Runtime server state, real physics, real gameplay scripts. |
| `Client` | Playtesting | `Players.LocalPlayer`, `PlayerGui`, input, camera, UI rendering. |

Create and edit in `Edit`. Switch with `start_stop_play({ is_start: true })` to verify
behavior, then `is_start: false` to return. Always stop the playtest when done - a running
playtest blocks all `Edit` work.

## Choosing a tool

| Intent | Tool |
| --- | --- |
| Find things | `search_game_tree` |
| Read one instance's full properties | `inspect_instance` |
| Find a script by name | `script_search` |
| Find code across all scripts | `script_grep` |
| Read a script | `script_read` |
| Write or patch a script | `multi_edit` |
| Build or change anything in the place | `execute_luau` |
| Check what a script logged | `get_console_output` |
| Test gameplay | `start_stop_play`, then `execute_luau` with `Server`/`Client` |
| Drive the player around | `user_keyboard_input`, `user_mouse_input`, `character_navigation` |
| Confirm a visual result | `screen_capture` |
| Look up engine API | `http_get` |
| Get marketplace or inventory content | `search_asset`, then `insert_asset` |
| AI-create 3D content | `generate_procedural_model`, `generate_mesh`, `generate_texture`, `segment_mesh`, `generate_material` |

`execute_luau` is the general escape hatch. When no tool expresses the change, write Luau.

See `references/mcp-tools.md` for exact parameters of every tool.

## Working loop

1. **Look before you change.** `search_game_tree` or `inspect_instance` first. Never guess
   a path, a part name, or whether something already exists.
2. **Change.** Prefer `execute_luau` for scene changes because it is deterministic and
   returns what actually happened. `multi_edit` for script source.
3. **Report.** `execute_luau` should `return` a short human-readable summary string. Confirm
   position, size, parent, and count - not just "ok".
4. **Verify visually when it matters.** `screen_capture` with a `capture_id`. Use
   `camera_position` and `look_at_position` to frame the subject, since the default viewport
   camera is wherever the user last left it.
5. **Verify behavior when it matters.** Playtest, assert with Luau, read the console.

Do not claim something works without checking. A `return` from Luau is evidence; an
assumption is not.

## Code Mode mechanics

- Tool names normalize to `Roblox_Studio_<tool>` for permissions.
- Some tools are strict about arguments and will reject a call with a clear
  "Missing key" error. Read the error and fix the argument rather than guessing.
- `screen_capture` returns image data directly - the image is delivered to the model as
  part of the tool result, so no extra preview step is needed.
- `generate_*` tools accept `async: true` and return a `jobId`. Prefer async, keep working,
  and only call `wait_job_finished({ jobId })` when a later step depends on the result.

## Built-in Roblox skills

The `skill` tool on this server returns deeper playbooks. Invoke before improvising:

| Skill | Use when |
| --- | --- |
| `rbx-debug` | Scripting bugs. Programmatic breakpoints and thread inspection. |
| `rbx-perf-profiling` | Frame time spikes, CPU/GPU bottlenecks, allocation hunting. |
| `rbx-scene-analysis` | Rendering cost, memory, unparented instances, animation/audio assets. |
| `rbx-unit-test` | Adding or fixing ModuleScript unit tests. |
| `rbx-device-simulator-lua` | UI across phone/tablet form factors. |
| `rbx-docs-search` | Engine API lookups through `http_get`. |
| `rbx-create-skill` | Authoring a custom Studio skill. |

## Gotchas

- Edit mode is refused during a playtest. Stop the playtest before structural edits.
- `screen_capture` needs a fresh, unique `capture_id` each call (`ScreenCapture_1`,
  `ScreenCapture_2`, ...).
- `search_game_tree` defaults to `max_depth: 3` and `head_limit: 200`. Widen deliberately,
  and narrow with `instance_type` or `keywords` instead of returning the whole DataModel.
- `script_grep` caps at 50 matches; `script_search` at 10. Narrow the query.
- `search_asset` defaults to `assetType: 'Model'`. For audio, decals, or images you must
  pass the matching type explicitly.
- `http_get` only accepts a few Roblox doc hosts, and class reference URLs must end in
  `.md`. Use the `query` parameter to pull just the relevant lines.
- Parts created in `Edit` need `Anchored = true` or they fall through the baseplate when
  the playtest starts.
- `multi_edit` is atomic - one bad `old_string` fails the whole batch. Read the file first
  and match exactly, including whitespace.
- Changes made in `Edit` during a session persist in the place. There is no undo tool, so
  confirm with the user before destructive removals and name what you are about to delete.

## References

- `references/mcp-tools.md` - every tool with its exact parameters and enums.
- `references/luau-recipes.md` - ready Luau for the operations you will do most.
