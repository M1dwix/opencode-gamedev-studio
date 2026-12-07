# AGENTS.md — rules for your game's agents

Copy this file into your game project root. OpenCode picks the rules up
automatically, and every agent (lead and sub-agents) follows one scheme:
the audit never conflicts with writes, the engine can't freeze from a request
storm, and errors get fixed to the end instead of being papered over.

## Roles

| Role | Agent | Does | Doesn't |
|------|-------|------|---------|
| Mapper | `explore` | Analyzes the project/scene structure: where things live, how they connect; searches code and settings | Never edits files or editor state |
| Auditor | `qa-lead` | Reads Output/console, finds script errors and broken references, runs playtests, checks regressions | Doesn't fix bugs itself; makes no design decisions |
| Executor | `lead-programmer` | Fixes targeted issues from the audit report; writes new logic per engine conventions | Doesn't silently rewrite architecture or "fix along the way" other people's systems |

Order: **explore (map) → qa-lead (audit, writes staging queue) → lead-programmer (executes queue) → qa-lead (re-verifies queue items)**.
Never skip the audit for "obvious" bugs in the engine.

## Hard rules

### R1. Audit is strictly read-only
Explore and qa-lead only read: files, search, scene/DataModel snapshots via MCP,
logs, playtests without saving edits. Writes happen only by lead-programmer
executing the staging queue (R1a) — or by the user.
The one exception: qa-lead writes its findings into the staging queue file
itself. That file is the audit output, not a project edit.

### R1a. Staging queue (audit → executor handoff)
qa-lead writes findings to `.opencode/audit-queue.md` — one ordered item per
issue, each with: severity, exact path/object, symptom, log/evidence line,
and the proposed change (a concrete diff or action, not a free-form complaint).
The queue header pins the audited revision (git HEAD when the project is
versioned; otherwise scene/prefab file hashes or mtimes plus audit time) —
so anyone can tell what state the findings describe.
lead-programmer is a dumb executor of that queue: works top-to-bottom, ticks
each item off when done, adds nothing on its own. If an item is impossible or
unclear, it goes back to qa-lead with a note instead of being reinvented.
qa-lead re-verifies completed items and strikes them from the queue.
QA re-reads the console/logs after **each** completed item, before the next
one starts — per-change verification is cheaper than untangling five fixes
at the end. If the current revision no longer matches the pinned one, the
queue is **stale**: lead-programmer stops, marks it stale, and hands it back
to qa-lead for re-audit instead of executing against a changed scene.
No queue file, no edits.

### R2. The editor is a single lock (at most 1–2 parallel MCP requests)
To the engine: no more than 1–2 parallel requests, no "one request per object"
loops, no fan-outs into one editor. One task — one engine. Wait for the answer,
then take the next step.
Treat the live editor connection as a single lock: exactly one agent holds it
at a time, and only the lock holder (the implementer executing the queue) may
make MCP write calls. Mapper/QA get read-only access; a second implementer
waits for the lock instead of opening a parallel session. Release the lock
between queue items so QA can re-read the console per change (R1a).
Split work by ownership, not task type: one agent owns a given scene/prefab/
level at a time — scene and prefab files are merge nightmares, so two agents
never edit the same one concurrently. Separate git worktrees only help for
code-only work outside the editor; merge those back one at a time.
Editor/scene work stays serialized through the queue.

### R3. Self-repair: log → cause → fix → re-verify
1. Read the log (Studio Output / Unreal Output Log / console) — don't guess.
2. Name the cause in one sentence, citing the exact line/object.
3. Fix the cause.
4. Re-verify the same way the error reproduced (playtest, MCP call, screenshot)
   and report the real result.
At most 3 attempts per error, then a report on what's left. Never invent engine APIs:
in doubt — check the docs, or say you didn't find it.

### R4. MCP exists only while the editor is open
MCP unavailable — say so plainly and offer the file path instead
(code to paste by hand, project file edits). Never pretend the engine is connected.

### R5. Safe changes
Before large edits: suggest saving the place/project or making a Git commit.
Describe any level/material/public-API change before applying it: what, where, why.

### R6. Response format
- Audit: `path/object` · symptom · log/evidence · severity (S1 crash … S4 polish).
- Fix: changed files/objects · essence of the change · how it was verified · what's left to the user.
- Conclusion first, details after. No fluff.
