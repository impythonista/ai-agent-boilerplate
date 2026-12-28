#!/bin/bash
set -e
PROJECT_NAME=$1
echo "Select Python Framework: 1) FastAPI  2) Django  3) Flask  4) Frappe/ERPNext  5) Skip"
read -p "Choice [1-5]: " FW
case $FW in
  1) python3 -m venv .venv && .venv/bin/pip install fastapi "uvicorn[standard]" pydantic ruff pytest && mkdir -p app && printf "from fastapi import FastAPI\napp = FastAPI(title=\"%s\")\n@app.get('/health')\ndef health(): return {'status': 'ok'}\n" "$PROJECT_NAME" > app/main.py ;;
  2) python3 -m venv .venv && .venv/bin/pip install django ruff pytest-django && .venv/bin/django-admin startproject config . ;;
  3) python3 -m venv .venv && .venv/bin/pip install flask ruff pytest && printf "from flask import Flask\ndef create_app():\n    app = Flask(__name__)\n    @app.get('/health')\n    def health(): return {'status': 'ok'}\n    return app\n" > app.py ;;
  4) bench init --frappe-branch version-16 "${PROJECT_NAME}-bench" ;;
  *) echo "Skipping Python scaffolding." ;;
esac
