#!/bin/sh
# The image runs as app (Trivy DS-0002). On Render the disk at /var/data is
# owned by root, so the app user is allowed to hand that one directory over
# before the site starts.
set -eu

prepare_disk() {
  if [ "$(id -u)" = "0" ]; then
    mkdir -p /var/data
    if [ ! -s /var/data/db.sqlite3 ] && [ -f /app/db.sqlite3 ]; then
      cp /app/db.sqlite3 /var/data/db.sqlite3
    fi
    chown -R app /var/data
    return
  fi

  sudo -n /bin/mkdir -p /var/data
  if [ ! -s /var/data/db.sqlite3 ] && [ -f /app/db.sqlite3 ]; then
    sudo -n /bin/cp /app/db.sqlite3 /var/data/db.sqlite3
  fi
  sudo -n /bin/chown -R app /var/data
}

prepare_disk
cd /app
python manage.py migrate
exec gunicorn config.wsgi:application --bind "0.0.0.0:${PORT:-8000}"
