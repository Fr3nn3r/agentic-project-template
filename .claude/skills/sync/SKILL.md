---
name: sync
description: "Triage and commit uncommitted changes. Use /sync, /sync status, or /sync commit."
argument-hint: "[status|commit]"
allowed-tools:
  - Bash(git *)
  - Read
  - Glob
---

# Repo Sync

**Action requested**: `$ARGUMENTS`

Parse the action from `$ARGUMENTS`. Default to `status` if empty.

## `/sync` or `/sync status`

1. Run `git status --porcelain` and `git diff --stat`.
2. Categorize every file by its status code:
   - **Modified** (`M`): tracked, changed
   - **Untracked** (`??`): new files
   - **Deleted** (`D`): tracked, missing from disk
   - **Staged** (index column `A`/`M`/`D`/`R`): already in index
3. Display a summary table: category, count, file list.

## `/sync commit`

1. Run `git status --porcelain`. If clean, report "Working tree clean" and stop.
2. If changes are already staged, **warn** and ask: include them in grouping, or `git reset HEAD` first?
3. If merge conflicts exist (status `U`), abort with: "Resolve conflicts before using /sync commit."
4. Run `git diff --stat` for context.
5. **Group files** using the path-prefix rules below.
6. **Generate commit messages** using prefix conventions:
   - `.claude/`, `scripts/`, root config -> `chore:`
   - `docs/`, `plans/` -> `docs:`
   - `.github/` -> `ci:`
   - `tests/` (standalone) -> `test:`
   - `src/` or `ui/` -> `feat:`, `fix:`, or `refactor:`
7. Present the proposal. For each commit show: message and file list with status codes.
8. Ask: **"Proceed with these commits? (yes / edit / abort)"**
   - **yes**: execute all commits in order
   - **edit**: ask what to change, re-present
   - **abort**: stop, leave working tree unchanged
9. Execute each commit:
    - `git add <files>` for modified/untracked
    - `git rm <files>` for deleted
    - `git commit -m "<message>"` (use HEREDOC, append `Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>`)
10. Show `git log --oneline -N` for the N new commits.
11. Remind: **"Commits are local only. Push when ready."**

## Grouping Rules

Assign each file to a group by **first matching rule**:

| Pattern | Group Key |
|---------|-----------|
| `.claude/**` | `claude` |
| `.github/**` | `ci` |
| `src/myapp/{mod}/**` | `src/{mod}` |
| `ui/src/components/**` | `ui/components` |
| `ui/src/pages/**` | `ui/pages` |
| `ui/src/**` (other) | `ui/core` |
| `ui/*` (root config) | `ui/config` |
| `tests/unit/test_{name}*` | `tests/{name}` |
| `tests/{subdir}/**` | `tests/{subdir}` |
| `scripts/{category}/**` | `scripts/{category}` |
| `docs/**` | `docs` |
| `plans/**` | `plans` |
| Root config (`*.toml`, `*.cfg`, `Makefile`, `.env*`) | `config` |
| Anything else | `misc` |

## Rules

- **Never auto-push** — always ask before pushing
- **Never force-push** — if push fails, report the error and let user decide
- **Confirm before committing** — always present the full proposal first
- **Preserve staging intent** — if user had manually staged files, don't silently unstage
- **Deleted files** get staged with `git rm`, not `git add`
