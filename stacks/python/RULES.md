
## Project Stack: Python (FastAPI / Django / Flask / Frappe)
- **Standards:** Follow PEP 8, use Python 3.11+ type hints on all function signatures, and manage dependencies via `pyproject.toml` or `requirements.txt`.
- **Framework Conventions:** Use Pydantic v2 for FastAPI validation; keep Django views lean; never edit core Frappe/ERPNext files (use custom app `hooks.py` and run `bench --site <site> migrate`).
- **Verification:** Run `ruff check .`, `ruff format --check .`, and `pytest` (or `bench run-tests`) before marking any task complete.
