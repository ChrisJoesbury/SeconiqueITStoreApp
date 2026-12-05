#!/bin/sh
# Render sets no-new-privileges, so sudo cannot take the root-owned disk.
# Start as root, give /var/data to app, then drop to that user for the site.
set -eu

mkdir -p /var/data
if [ ! -s /var/data/db.sqlite3 ] && [ -f /app/db.sqlite3 ]; then
  cp /app/db.sqlite3 /var/data/db.sqlite3
fi
chown -R app:app /var/data

cd /app
setpriv --reuid=app --regid=app --init-groups -- python manage.py migrate
exec setpriv --reuid=app --regid=app --init-groups -- gunicorn config.wsgi:application --bind "0.0.0.0:${PORT:-8000}"
