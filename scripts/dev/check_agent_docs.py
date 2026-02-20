#!/usr/bin/env python
"""Validate agent-facing documentation references and local skill links."""

from __future__ import annotations

import re
import sys
from pathlib import Path

DOC_REFERENCE_PATTERN = re.compile(r"\.claude/docs/[A-Za-z0-9._-]+\.md")


def _validate_agents_doc_references(repo_root: Path) -> list[str]:
    agents_path = repo_root / "AGENTS.md"
    if not agents_path.exists():
        return ["AGENTS.md is missing from repository root."]

    text = agents_path.read_text(encoding="utf-8")
    referenced_docs = sorted(set(DOC_REFERENCE_PATTERN.findall(text)))
    if not referenced_docs:
        return ["No .claude/docs/*.md references found in AGENTS.md."]

    issues: list[str] = []
    for rel_path in referenced_docs:
        if not (repo_root / rel_path).exists():
            issues.append(f"Missing referenced doc: {rel_path}")
    return issues


def _find_broken_skill_links(repo_root: Path) -> list[str]:
    skills_dir = repo_root / ".claude" / "skills"
    if not skills_dir.exists():
        return []

    issues: list[str] = []
    for entry in sorted(skills_dir.iterdir()):
        if entry.is_symlink() and not entry.exists():
            issues.append(f"Broken skill link: {entry.as_posix()}")
    return issues


def main() -> int:
    repo_root = Path(__file__).resolve().parents[2]
    issues = _validate_agents_doc_references(repo_root)
    warnings = _find_broken_skill_links(repo_root)

    if issues:
        print("Agent documentation validation failed:")
        for issue in issues:
            print(f"- {issue}")
        return 1

    if warnings:
        print("Agent documentation validation warnings:")
        for warning in warnings:
            print(f"- {warning}")
        print("Proceeding because warnings are non-blocking.")
        return 0

    print("Agent documentation validation passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
