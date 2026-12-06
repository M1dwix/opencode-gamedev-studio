#!/usr/bin/env python3
"""Repo validation for OpenCode GameDev Studio.

Checks (stdlib only):
- every agent in .opencode/agents has description + mode frontmatter
- every skill in .opencode/skills has SKILL.md with name + description
- relative markdown links in top-level docs resolve to existing files
- config/*.jsonc parses as JSON after stripping // comments
- no real-looking OpenRouter keys (sk-or-... long tokens) in text files
Exit code 1 with a list of problems, otherwise prints a short OK summary.
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
problems = []


def rel(p):
    return os.path.relpath(p, ROOT).replace(os.sep, "/")


def read(p):
    with open(p, encoding="utf-8", errors="replace") as f:
        return f.read()


# agents
agents_dir = os.path.join(ROOT, ".opencode", "agents")
agents = sorted(f for f in os.listdir(agents_dir) if f.endswith(".md")) if os.path.isdir(agents_dir) else []
for name in agents:
    text = read(os.path.join(agents_dir, name))
    head = text.split("---")[1] if text.count("---") >= 2 else ""
    if "description:" not in head or "mode:" not in head:
        problems.append(f"agent frontmatter missing description/mode: {name}")

# skills
skills_dir = os.path.join(ROOT, ".opencode", "skills")
skill_count = 0
if os.path.isdir(skills_dir):
    for d in sorted(os.listdir(skills_dir)):
        skill_md = os.path.join(skills_dir, d, "SKILL.md")
        if not os.path.isfile(skill_md):
            problems.append(f"skill without SKILL.md: {d}")
            continue
        skill_count += 1
        text = read(skill_md)
        head = text.split("---")[1] if text.count("---") >= 2 else ""
        if "name:" not in head or "description:" not in head:
            problems.append(f"skill frontmatter missing name/description: {d}")

# relative markdown links (top-level docs only; .opencode skill docs use placeholders)
link_roots = ["README.md", "START-HERE.md", "CONTRIBUTING.md", "docs", "examples", "templates"]
md_files = []
for item in link_roots:
    p = os.path.join(ROOT, item)
    if os.path.isfile(p):
        md_files.append(p)
    elif os.path.isdir(p):
        md_files += [os.path.join(p, f) for f in sorted(os.listdir(p)) if f.endswith(".md")]
for p in md_files:
    base = os.path.dirname(p)
    for target in re.findall(r"\]\(([^)]+)\)", read(p)):
        if target.startswith(("http", "#", "mailto")):
            continue
        target = target.split("#")[0]
        if not target:
            continue
        if not os.path.exists(os.path.normpath(os.path.join(base, target))):
            problems.append(f"broken link in {rel(p)}: {target}")


def strip_jsonc(text):
    out, in_str, esc = [], False, False
    i = 0
    while i < len(text):
        c = text[i]
        if in_str:
            out.append(c)
            if esc:
                esc = False
            elif c == "\\":
                esc = True
            elif c == '"':
                in_str = False
        elif c == '"':
            in_str = True
            out.append(c)
        elif c == "/" and i + 1 < len(text) and text[i + 1] == "/":
            while i < len(text) and text[i] != "\n":
                i += 1
            out.append("\n")
            continue
        else:
            out.append(c)
        i += 1
    return "".join(out)


for cfg in ["config/opencode.example.jsonc", "config/opencode.project.example.jsonc"]:
    p = os.path.join(ROOT, cfg)
    if os.path.isfile(p):
        try:
            json.loads(strip_jsonc(read(p)))
        except Exception as e:
            problems.append(f"jsonc parse failed {cfg}: {e}")

# secret scan (same idea as pack scripts)
key_re = re.compile(r"sk-or-[A-Za-z0-9\-_]{20,}")
for dp, _dn, fn in os.walk(ROOT):
    if ".git" in dp.split(os.sep):
        continue
    for f in fn:
        if f.endswith((".md", ".json", ".jsonc", ".ps1", ".sh", ".bat", ".txt", ".py", ".yml")):
            p = os.path.join(dp, f)
            if key_re.search(read(p)):
                problems.append(f"possible API key found: {rel(p)}")

if problems:
    print("VALIDATION FAILED:")
    for p in problems:
        print(" -", p)
    sys.exit(1)
print(f"OK: {len(agents)} agents, {skill_count} skills, links and configs valid, no keys found.")
