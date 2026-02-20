# =============================================================================
# Project Template — Development Makefile
# =============================================================================
# Works in Git Bash on Windows. Run: make <target>
#
# Targets:
#   setup     Install all dependencies (Python + Node)
#   test      Run all tests (Python unit + UI unit)
#   lint      Check code quality (warn-only, never fails)
#   fmt       Auto-format code (Python + TypeScript)
#   check     Full pre-commit check (lint + test)
# =============================================================================

SHELL := /bin/bash
.DEFAULT_GOAL := help

PYTHON := python

.PHONY: help setup test lint fmt check check-agent-docs \
        setup-py setup-ui setup-hooks test-py test-ui \
        lint-py lint-ui fmt-py fmt-ui

# ---------------------------------------------------------------------------
# help
# ---------------------------------------------------------------------------
help:  ## Show available targets
	@$(PYTHON) -c "import re, pathlib; p=pathlib.Path('Makefile'); lines=p.read_text(encoding='utf-8').splitlines(); [print(f'  {m.group(1):<14} {m.group(2)}') for line in lines if (m:=re.match(r'^([a-zA-Z_-]+):.*?## (.*)$$', line))]"

# ---------------------------------------------------------------------------
# setup
# ---------------------------------------------------------------------------
setup: setup-py setup-ui setup-hooks  ## Install all dependencies (Python + Node + hooks)

setup-py:  ## Install Python dependencies
	$(PYTHON) -m pip install -e ".[dev]"

setup-ui:  ## Install UI dependencies
	cd ui && npm install

setup-hooks:  ## Install git hooks (secret scanning)
	git config core.hooksPath scripts/hooks

# ---------------------------------------------------------------------------
# check-agent-docs
# ---------------------------------------------------------------------------
check-agent-docs:  ## Validate AGENTS.md doc links and skill links
	$(PYTHON) scripts/dev/check_agent_docs.py

# ---------------------------------------------------------------------------
# test
# ---------------------------------------------------------------------------
test: test-py test-ui  ## Run all tests

test-py:  ## Run Python unit tests
	$(PYTHON) -m pytest tests/unit/ --no-cov -q

test-ui:  ## Run UI unit tests
	cd ui && npx vitest run

# ---------------------------------------------------------------------------
# lint  (warn-first: - prefix = always exits 0)
# ---------------------------------------------------------------------------
lint: lint-py lint-ui  ## Check code quality (Python + TypeScript)

lint-py:  ## Lint Python with Ruff
	-$(PYTHON) -m ruff check src/ tests/ scripts/
	-$(PYTHON) -m ruff format --check src/ tests/ scripts/

lint-ui:  ## Lint TypeScript/React with ESLint + Prettier
	-cd ui && npx eslint src/
	-cd ui && npx prettier --check "src/**/*.{ts,tsx}"

# ---------------------------------------------------------------------------
# fmt  (auto-fix)
# ---------------------------------------------------------------------------
fmt: fmt-py fmt-ui  ## Auto-format all code

fmt-py:  ## Format Python with Ruff
	$(PYTHON) -m ruff format src/ tests/ scripts/
	$(PYTHON) -m ruff check --fix src/ tests/ scripts/

fmt-ui:  ## Format TypeScript/React with Prettier + ESLint fix
	cd ui && npx prettier --write "src/**/*.{ts,tsx}"
	-cd ui && npx eslint --fix src/

# ---------------------------------------------------------------------------
# check  (full pre-commit)
# ---------------------------------------------------------------------------
check: check-agent-docs lint test  ## Full quality check (docs + lint + test)
