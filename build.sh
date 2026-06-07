#!/usr/bin/env bash
# Render runs this on every deploy.
set -o errexit

pip install -r requirements.txt

python manage.py collectstatic --no-input

python manage.py migrate

# Load demo users/roles/resources. The command is safe to re-run —
# it skips anything that already exists.
python manage.py setup_demo
