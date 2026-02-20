# Commands Reference

## Backend
```bash
uvicorn myapp.api.main:app --reload --port 8000
```

## Frontend
```bash
cd ui && npm run dev
```

## Tests
```bash
python -m pytest tests/unit/ --no-cov -q                     # Full suite
python -m pytest tests/unit/test_health.py -v --tb=short      # Specific file
python -m pytest tests/unit/ -k "health" --tb=short           # By keyword
cd ui && npx vitest run                                       # Frontend tests
```

## Quality
```bash
make lint          # Warn-only linting
make fmt           # Auto-format
make check         # Full check: lint + test
```
