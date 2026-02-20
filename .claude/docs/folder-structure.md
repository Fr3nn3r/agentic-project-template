# Repo Folder Structure — WHERE TO PUT THINGS

When saving files, **always use the correct subfolder**. Never dump files at a folder root.

## `docs/` — Working documents (human-authored, not code)
| Subfolder | What goes here | Examples |
|-----------|---------------|---------|
| `analyses/` | Deep-dives, error studies, post-mortems | Investigation results, analysis docs |
| `reports/` | Formal reports, deliverables | Report .docx/.md, generated charts |
| `archive/` | Completed/superseded documents | Old notes, outdated analyses |

## `scripts/` — Executable scripts (not docs, not data)
| Subfolder | What goes here | Examples |
|-----------|---------------|---------|
| `dev/` | Daily dev tooling: start, restart, test | start-*.sh, dev helpers |
| `hooks/` | Git hooks | pre-commit |

## `plans/` — Implementation plans
| Subfolder | What goes here |
|-----------|---------------|
| `active/` | Current implementation plans (`plan-<feature>.md`) |
| `archive/` | Completed/abandoned plans |

## Other folders
| Folder | Purpose |
|--------|---------|
| `.claude/docs/` | Agent reference docs (architecture, etc.) — on-demand |
| `.claude/skills/` | Agent skills (`/rules`, `/sync`, etc.) |

## Rules
- **"Save this analysis"** -> `docs/analyses/`
- **"Save this report"** -> `docs/reports/`
- **Never create files at a folder root** when a subfolder exists for that type
- **When unsure**, ask which subfolder — don't guess
