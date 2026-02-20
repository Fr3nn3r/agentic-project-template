# My App

Full-stack application: Python/FastAPI backend + React/TypeScript frontend.

## Stack

Python 3.9+ / FastAPI / Pydantic | React 18 / TypeScript / Tailwind | File-based JSON

## Component Reference (on-demand docs in `.claude/docs/`)
| Component | Doc file | What it covers |
|-----------|----------|----------------|
| Architecture rules | `architecture-rules.md` | Code org, SSOT, review checklist |
| Versioning | `versioning.md` | Semver, commit prefixes, bump script |
| Folder structure | `folder-structure.md` | Repo subfolder layout and filing rules |
| Commands | `commands.md` | Full CLI reference (backend, frontend, tests) |

## Development Environment

This project is developed on **Windows**. Always use forward slashes in file paths.

## Commands

```bash
# Backend
uvicorn myapp.api.main:app --reload --port 8000

# Frontend
cd ui && npm run dev

# Tests
python -m pytest tests/unit/ --no-cov -q     # Backend tests
cd ui && npx vitest run                       # Frontend tests

# Linting & formatting
make lint          # Ruff (Python) + ESLint/Prettier (TypeScript) — warn-only
make fmt           # Auto-format all code
make check         # Full quality check: lint + test
```

## Architecture Rules (CRITICAL)

- **No god files**: add code to `api/routers/`, `api/services/`, not `api/main.py`
- **Routers delegate to services**: no business logic in endpoint functions
- **Single source of truth**: derived values are computed in one place, never recomputed elsewhere
- Full rules: `.claude/docs/architecture-rules.md`

## Conventions

- Python: snake_case | TypeScript: camelCase | Classes: PascalCase
- **Prefer long, descriptive names** that disambiguate meaning
- Test new/changed logic with pytest or Vitest
- Do not start/stop dev servers automatically — ask the user first

## Linting & Formatting

```bash
make lint          # Ruff (Python) + ESLint/Prettier (TypeScript) — warn-only, never fails
make fmt           # Auto-format all code
make check         # Full quality check: lint + test
```

**Tools:** Ruff (`ruff.toml`) for Python | ESLint 9 (`ui/eslint.config.js`) + Prettier (`ui/.prettierrc.json`) for TypeScript/React

**Policy:** Warn-first. Lint shows issues but does not block. Fix what you touch.

## Preferred Patterns

- **Rule of 3**: Do not create an abstraction until you have 3 real uses. Copy-paste is fine for 2.
- **Functions over class hierarchies**: A function is simpler than a class with one method. Prefer it.
- **No future-proofing**: Do not add extension points, plugin systems, or factory patterns unless there is a documented requirement today.
- **Minimal files**: If a change adds more files than tests, reconsider. Favor adding to existing modules.

## Versioning & Commits

- Prefixes: `fix:` (PATCH), `feat:` (MINOR), `BREAKING CHANGE:` (MAJOR), `chore:`, `docs:`, `refactor:`, `test:`
- Version bump: `.\scripts\version-bump.ps1 patch|minor|major`
- Full details: `.claude/docs/versioning.md`

## Testing

- Run all backend tests: `python -m pytest tests/unit/ --no-cov -q`
- Use `--no-cov` to skip coverage collection (faster)
- Use `-k` for keyword filtering: `pytest -k "health" --tb=short`

## Key Paths

- Backend: `src/myapp/` (api/, schemas/, storage/, utils/)
- Frontend: `ui/src/` (App.tsx, components/, pages/)
- Tests: `tests/unit/`
- Scripts: `scripts/dev/`, `scripts/hooks/`

## Security

- Never commit API keys, tokens, or credentials
- Use `.env` for secrets (gitignored); see `.env.example` for required variables
