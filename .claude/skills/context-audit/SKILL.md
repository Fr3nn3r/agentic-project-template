---
name: context-audit
description: "Audit Claude Code context for duplicates, bloat, and stale content. Use /context-audit to review what gets loaded every session and find savings."
allowed-tools:
  - Read
  - Glob
  - Grep
  - Bash
---

# Context Audit

Audit all always-loaded context sources for duplicates, bloat, and waste. The goal is to keep the default session context as lean as possible.

## Always-Loaded Context Sources

These are loaded into every new session automatically and cost tokens:

| Source | Path | Scope |
|--------|------|-------|
| Global CLAUDE.md | `~/.claude/CLAUDE.md` | All projects |
| Project CLAUDE.md | `CLAUDE.md` (repo root) | This project |
| Auto-memory | `~/.claude/projects/{project-key}/memory/MEMORY.md` | This project |
| Skill triggers | All `SKILL.md` frontmatter descriptions | All matched |

Note: Skill **body** content is only loaded when invoked. Only the `name` + `description` frontmatter is always loaded.

## On-Demand Context (NOT always loaded -- no concern)

- `.claude/docs/*.md` -- loaded only when a skill references them via Read
- Skill body content -- loaded only on `/skill-name` invocation

## Audit Procedure

Run each check below and compile a report.

### 1. Measure context sizes

Read each always-loaded file. Estimate tokens (rough: `word_count * 1.3`).

Files to read:
- `~/.claude/CLAUDE.md`
- `CLAUDE.md` (project root)
- The auto-memory file (check `~/.claude/projects/` for the matching project key)

Report a table: file, line count, estimated tokens.

### 2. Detect content duplication across files

Compare the always-loaded files for overlapping content. Look for:
- Identical or near-identical sections
- Same information stated in different words
- Paths or conventions repeated across files

For each duplicate found, report:
- What content is duplicated
- Which files contain it
- Recommendation: which file should be the single source

### 3. Detect duplicate skills

Check for name collisions across skill levels:

```
.claude/skills/*/SKILL.md
~/.claude/skills/*/SKILL.md
```

### 4. Check CLAUDE.md section sizes

Parse `CLAUDE.md` by `##` headings. For each section, report line count. Flag sections over 30 lines as candidates for moving to `.claude/docs/`.

### 5. Check for stale content

Look for:
- References to deleted files or removed features
- TODOs or "known issues" that may have been resolved

## Output Format

Present results as a structured report with sections for: Token Budget, Duplicates Found, Duplicate Skills, Large Sections, Stale Content, Suggested Actions.
