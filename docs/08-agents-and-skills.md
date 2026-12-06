# 08. Agents and skills: who is who

The kit includes **58 agents** (`.opencode/agents/*.md`) and **38 skills**
(`.opencode/skills/*/SKILL.md`). The installer copies them into
`~/.config/opencode/agents/` and `~/.config/opencode/skills/` — then they work in
every project. The files ship as open markdown in the repo: read and tweak any
prompt to taste.

How to use: the lead agent `game-lead` picks specialists for the task itself.
By hand: a sub-agent is invoked via Task (or just describe the task and the lead
will call whoever is needed).

## Leadership and coordination

| Agent | Role |
|---|---|
| `game-lead` | The kit's main (primary) agent: takes a task, splits it, hands parts to sub-agents, verifies the result |
| `creative-director` | Top creative authority: game vision, tone, aesthetic direction |
| `technical-director` | Top technical authority: architecture, tech stack, cross-domain conflicts |
| `producer` | Production: sprints, schedules, scope, cross-department coordination |
| `lead-programmer` | Technical lead: code architecture, tech debt, standards, development velocity |
| `explore` | Read-only: maps files/projects, searches code — never edits |

## Design and content

| Agent | Role |
|---|---|
| `game-designer` | Mechanics, systems, player progression, difficulty |
| `systems-designer` | Subsystems: combat formulas, progression, economy, stats |
| `level-designer` | Levels, encounters, pacing, spatial puzzles |
| `economy-designer` | In-game economies: currencies, pricing, rewards, balance |
| `narrative-director` | Story structure, characters, dialogue systems |
| `world-builder` | Lore: factions, cultures, history, geography, ecology |
| `writer` | Dialogue, lore entries, item descriptions, all player-facing text |
| `ux-designer` | User flows, information architecture, usability |
| `accessibility-specialist` | Accessibility: colorblind modes, subtitle sizing, alternative input |

## Programming (general)

| Agent | Role |
|---|---|
| `gameplay-programmer` | Gameplay systems: movement, combat, abilities, inventory |
| `engine-programmer` | Core engine: rendering, physics, audio engine, platforms |
| `ai-programmer` | AI: pathfinding, behavior trees, state machines, utility AI |
| `network-programmer` | Networking: client-server, sync, replication, lag compensation |
| `ui-programmer` | UI systems: menus, HUDs, dialogs, input handling |
| `tools-programmer` | Internal tools: editor extensions, pipeline scripts |
| `prototyper` | Rapid prototypes to validate mechanics (standards relaxed for speed) |

## Art, audio, analytics, quality

| Agent | Role |
|---|---|
| `art-director` | Visual identity: art bible, palettes, asset standards, UI/UX visuals |
| `audio-director` | Sonic identity: music direction, sound design, mix balance |
| `sound-designer` | SFX specs, audio events, mixing parameters |
| `technical-artist` | The art⇄code bridge: shaders, VFX, render optimization, pipelines |
| `performance-analyst` | Profiling: bottlenecks, memory, frame time, budgets |
| `analytics-engineer` | Telemetry, player behavior, A/B tests, dashboards |
| `qa-lead` | Test strategy, bug triage, release quality gates |
| `qa-tester` | Test cases, checklists, bug reports, regression checks |
| `security-engineer` | Anti-cheat/exploit protection, secure networking, data privacy |
| `devops-engineer` | Builds, CI/CD, version control workflow, deployment |

## Production, release, community

| Agent | Role |
|---|---|
| `release-manager` | Release pipeline: certification, store submissions, versioning, release day |
| `live-ops-designer` | Post-launch: events, seasonal content, retention — without predatory monetization |
| `community-manager` | Player communication: patch notes, social posts, feedback, crisis comms |
| `localization-lead` | Localization: string architecture, translation pipeline, locales |

## Engine specialists

| Agent | Engine / area |
|---|---|
| `roblox-specialist` | Roblox Studio + Luau, DataModel, Roblox Studio MCP |
| `unreal-specialist` | Unreal Engine 5 as a whole |
| `ue-blueprint-specialist` | UE Blueprint: architecture, the BP/C++ boundary, graph optimization |
| `ue-gas-specialist` | UE Gameplay Ability System: abilities, effects, AttributeSets, tags |
| `ue-replication-specialist` | UE networking: replication, RPCs, prediction, relevancy, bandwidth |
| `ue-umg-specialist` | UE UMG/CommonUI: widget hierarchy, data binding, input routing |
| `unity-specialist` | Unity as a whole: MonoBehaviour vs DOTS, Input System, UI Toolkit |
| `unity-dots-specialist` | Unity DOTS/ECS: Entities, Jobs, Burst, DOTS rendering |
| `unity-addressables-specialist` | Addressable groups, async loading, bundles, catalogs |
| `unity-ui-specialist` | Unity UI: UI Toolkit (UXML/USS), UGUI, data binding |
| `unity-shader-specialist` | Unity shaders/VFX: Shader Graph, HLSL, URP/HDRP, post-processing |
| `godot-specialist` | Godot 4 as a whole: GDScript vs C# vs GDExtension |
| `godot-gdscript-specialist` | GDScript: static typing, signals, patterns, performance |
| `godot-shader-specialist` | Godot shading language, visual shaders, post-processing |
| `godot-gdextension-specialist` | GDExtension: C/C++/Rust bindings, native code, the GDScript boundary |
| `gamemaker-specialist` | GameMaker Studio 2 as a whole: GML architecture, objects/events |
| `gamemaker-gml-specialist` | GML: the language, style, patterns, memory management, the full API |
| `gamemaker-assets-specialist` | GMS2 assets: texture groups/pages, audio groups, VRAM budgets |
| `gamemaker-performance-specialist` | GMS2 performance: draw-call batching, instance deactivation, profiling |
| `gamemaker-shader-specialist` | GMS2 shaders: GLSL ES, surfaces, post-processing, uniforms |
| `gamemaker-ui-specialist` | GMS2 UI: Draw GUI, HUDs, menu stacks, sequences, cross-platform input |
| `gamemaker-networking-specialist` | GMS2 networking: sockets, buffers, UDP/TCP, rollback/lockstep, Steam |

## Skills (38)

A skill is a ready-made work process the agent loads for a task. Main groups:

- **Ideation and design:** `brainstorm`, `design-system`, `design-review`, `map-systems`, `start`
- **Planning:** `sprint-plan`, `milestone-review`, `estimate`, `scope-check`, `gate-check`, `retrospective`
- **Code and quality:** `code-review`, `bug-report`, `balance-check`, `tech-debt`, `hotfix`, `asset-audit`
- **Teams (orchestration):** `team-combat`, `team-level`, `team-narrative`, `team-ui`, `team-audio`, `team-polish`, `team-release`
- **Content and release:** `changelog`, `patch-notes`, `launch-checklist`, `release-checklist`, `playtest-report`, `localize`, `architecture-decision`, `reverse-document`
- **Engines and utilities:** `roblox-studio`, `setup-engine`, `project-stage-detect`, `prototype`, `perf-profile`, `onboard`

The full list is the `.opencode/skills/` folder in the repo; each skill's
description lives in its `SKILL.md` (`description` field).

## Editing your own agents

- In `~/.config/opencode/agents/<name>.md` edit the prompt body — it's a Markdown instruction.
- The `model:` line is deliberately **not pinned** in the kit's files — every agent
  inherits your config's default model. Want a strong model for QA only? Add to its
  frontmatter: `model: openrouter/<model-id>`.
- After edits: restart OpenCode (config/agents reload live; `/reload` forces a full reload).
