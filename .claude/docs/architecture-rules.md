# Architecture Rules

## Code Organization

**Where to put new code:**
| Adding... | Put it in... |
|-----------|--------------|
| New API endpoint | `api/routers/{domain}.py` (create if needed) |
| New business logic | `api/services/{domain}.py` |
| New storage logic | `storage/{domain}.py` |
| Shared data models | `schemas/` |

**Red flags - STOP and ask user:**
- Adding >50 lines to any single file
- Any edit to `api/main.py`
- Duplicating logic that exists elsewhere

## Single Source of Truth for Computed Values

Derived values must be computed in **exactly one place**. Every other layer reads and displays the result -- never recomputes it.

**Rule:** If a value exists in the API response, display it. If it doesn't, add it to the API response from the authoritative source -- don't recompute it client-side.

## Developer Guidelines

### Core Principles
1. **Single responsibility**: each file/class/module should have one clear job.
2. **IO at the edges**: keep filesystem/network calls in dedicated boundary layers.
3. **Explicit configuration**: no side effects on import; load config once at startup.
4. **Small changes, frequent cleanup**: refactor incrementally as you add features.

### Practical Rules
- **Limit file size**: if a file crosses ~400-500 lines, split it.
- **No new god files**: new endpoints/services belong in small modules.
- **No copy-pasted logic**: extract shared logic into a helper/service.
- **No global mutable state**: avoid module-level variables that change at runtime.

### Module Structure
- `api/` -- endpoints and request/response models only.
- `api/services/` -- business logic, calls storage/services.
- `storage/` -- data access only, no domain logic.
- `schemas/` -- single source of truth for shared data models.

### Review Checklist
- [ ] Does this change introduce or expand a god file?
- [ ] Can any logic be extracted into a service or helper?
- [ ] Are there new implicit dependencies or global side effects?
- [ ] Are we duplicating logic that already exists?
- [ ] Are we keeping IO and domain logic separated?
