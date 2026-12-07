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
lead-programmer is a dumb executor of that queue: works top-to-bottom, ticks
each item off when done, adds nothing on its own. If an item is impossible or
unclear, it goes back to qa-lead with a note instead of being reinvented.
qa-lead re-verifies completed items and strikes them from the queue.
No queue file, no edits.

### R2. At most 1–2 parallel MCP requests
To the engine: no more than 1–2 parallel requests, no "one request per object"
loops, no fan-outs into one editor. One task — one engine. Wait for the answer,
then take the next step.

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
