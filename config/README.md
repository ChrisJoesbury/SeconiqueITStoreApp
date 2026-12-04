# Config

Django project package. This is the settings and entry point for the whole site. The store itself lives in `stockroom`.

## Files

| File | Purpose |
| --- | --- |
| `settings.py` | Installed apps, database path, hosts, CSRF, static files, and login redirects |
| `urls.py` | Root URL configuration. Admin is mounted here, and every other path is included from `stockroom.urls` |
| `wsgi.py` | WSGI entry used by Gunicorn in the Docker image |
| `asgi.py` | ASGI entry. The deployed app uses WSGI |
| `__init__.py` | Marks this directory as a Python package |

`manage.py` in the project root points at `config.settings`.
