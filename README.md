# My App

Full-stack project template: Python/FastAPI backend + React/TypeScript frontend, with Claude Code config, documentation structure, and dev tooling pre-configured.

## Quick Start

```bash
# Backend
python -m pip install -e ".[dev]"
make setup-hooks

# Frontend
cd ui && npm install

# Run
uvicorn myapp.api.main:app --reload --port 8000
cd ui && npm run dev
```

## Project Structure

```
src/myapp/           Python backend (FastAPI + Pydantic)
ui/src/              React frontend (Vite + TypeScript + Tailwind)
tests/               Python tests (pytest)
scripts/             Dev scripts, git hooks, version bump
docs/                Working documents (analyses, reports)
plans/               Implementation plans
.claude/             Claude Code config (docs, skills)
```

## Commands

```bash
make setup           # Install all dependencies
make test            # Run all tests (Python + UI)
make lint            # Check code quality (warn-only)
make fmt             # Auto-format all code
make check           # Full quality check (lint + test)
```

## Customizing the Template

After creating a new repo from this template, update these placeholders:

- [ ] **Python package name**: Rename `src/myapp/` directory and update `pyproject.toml` (`name`), `ruff.toml` (`known-first-party`), `Makefile`, `AGENTS.md`, `CLAUDE.md`, and all import statements
- [ ] **UI package name**: Update `name` in `ui/package.json`
- [ ] **Version**: Set initial version in `pyproject.toml` and `ui/package.json`
- [ ] **FastAPI title**: Update `title` in `src/myapp/api/main.py`
- [ ] **HTML title**: Update `<title>` in `ui/index.html`
- [ ] **License**: Replace `[YEAR]` and `[FULLNAME]` in `LICENSE`
- [ ] **README**: Replace this content with your project description
- [ ] **AGENTS.md**: Update stack description, key paths, and golden modules
- [ ] **CLAUDE.md**: Update skill list and key paths
- [ ] **CI workflow**: Adjust Python/Node versions and test commands in `.github/workflows/ci.yml`

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Backend | Python 3.9+, FastAPI, Pydantic v2, Uvicorn |
| Frontend | React 18, TypeScript, Vite 5, Tailwind CSS |
| Testing | pytest (backend), Vitest (frontend) |
| Linting | Ruff (Python), ESLint 9 + Prettier (TypeScript) |
| Dev tooling | Makefile, pre-commit hooks, version-bump script |

## License

MIT
