---
name: doc-check
description: "Check project documentation is current. Use /doc-check to verify docs match live code."
allowed-tools:
  - Read
  - Glob
  - Grep
  - Bash
---

# Documentation Freshness Check

Verify that project documentation (CLAUDE.md, README.md, AGENTS.md, `.claude/docs/`, skills) accurately reflects the current codebase. Report stale references, missing files, and drift.

## Checks to Run

### 1. CLAUDE.md path references

Extract every file/directory path mentioned in `CLAUDE.md`. For each, verify it exists using Glob. Report any broken references.

### 2. Component Reference table completeness

Read the Component Reference table in `AGENTS.md`. For each row:
- Verify the `.claude/docs/{file}` exists
- Read the doc file and spot-check that the modules/files it describes still exist

Also check the reverse: are there `.claude/docs/*.md` files NOT listed in the table?

### 3. On-demand doc freshness (`.claude/docs/`)

For each file in `.claude/docs/`:
- Read it and extract referenced source paths
- Verify those paths exist using Glob
- Flag references to files/modules that no longer exist

### 4. Skill references

For each skill in `.claude/skills/`:
- Verify it's listed in the Custom Skills section of CLAUDE.md
- Check for broken symlinks

### 5. Cross-reference stale content

Look for:
- References to deleted files or renamed modules
- TODO/FIXME/HACK comments in doc files

## Output Format

Present results as a structured report with sections for: Broken References, Stale Docs, Missing Documentation, Summary, Suggested Actions. Be specific and actionable.
