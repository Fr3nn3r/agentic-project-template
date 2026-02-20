# Claude Code — Project Instructions

## MANDATORY FIRST ACTION

Before responding to ANY user request, use the Read tool to read `AGENTS.md` in the repository root. It contains all project rules, architecture conventions, commands, and coding patterns. **Proceeding without reading it will cause architecture violations and broken conventions.** Do this FIRST, before any other action. If you have already read it in this session, you do not need to read it again.

## Shell Environment (Windows + Git Bash)

Claude Code runs Bash commands through **Git Bash**, not Windows CMD or PowerShell.

**Rules for all Bash tool calls:**
- **Never use Windows commands**: no `dir`, `type`, `findstr`, `del`, `copy`, `move`
- **Never use `2>nul`** — use `2>/dev/null`
- **Never use backslash paths** — use forward slashes
- **Use Unix equivalents**: `ls` not `dir`, `cat` not `type`, `rm` not `del`

**Prefer dedicated tools over Bash for file operations:**
| Instead of... | Use... |
|---------------|--------|
| `ls`, `find` (listing files) | `Glob` tool |
| `cat`, `head`, `tail` (reading files) | `Read` tool |
| `grep`, `rg` (searching content) | `Grep` tool |

**Only use Bash for**: `git`, `python`, `npm`, `pytest`, `make`, and other CLI programs.

## Custom Skills

Available slash commands:
- `/rules` — Load project rules from AGENTS.md (use at session start)
- `/context-audit` — Audit context for duplicates and bloat
- `/doc-check` — Verify documentation matches live code
- `/sync [status|commit]` — Triage uncommitted changes into logical commits

## Context Management

- **On-demand reference** (loaded only when invoked):
  - `.claude/docs/architecture-rules.md` — Code org and review checklist
  - `.claude/docs/versioning.md` — Semver and commit prefixes
  - `.claude/docs/folder-structure.md` — Where to put files
  - `.claude/docs/commands.md` — Full CLI reference
- Run `/context-audit` periodically to check for duplicates and bloat.

## Code Review

Ask directly and scope the review to files, commits, or a diff range:

```
Please review src/myapp/api/routers/health.py for bugs and missing tests.
Code review the last commit.
Review the diff between main and my branch feature/x.
```

## Key Paths

- Backend: `src/myapp/` (api/, schemas/, storage/, utils/)
- Frontend: `ui/src/` (App.tsx, components/, pages/)
- Tests: `tests/unit/`
- Scripts: `scripts/dev/`, `scripts/hooks/`
