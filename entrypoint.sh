#!/bin/sh
# Prepare the Render disk, then run the site as the app user.
set -eu

mkdir -p /var/data

# A new disk has no store database. Seed it once from the copy in the image.
# An existing disk database is left in place.
if [ ! -s /var/data/db.sqlite3 ] && [ -f /app/db.sqlite3 ]; then
  cp /app/db.sqlite3 /var/data/db.sqlite3
fi

chown -R app:app /var/data

exec su -s /bin/sh app -c "cd /app && python manage.py migrate && exec gunicorn config.wsgi:application --bind 0.0.0.0:${PORT:-8000}"
