# Migrations

Django schema history for the store database. `python manage.py migrate` applies these in order. The included `db.sqlite3` already has them applied.

## Files

| File | Purpose |
| --- | --- |
| `0001_initial.py` | Assets, consumables, usage, and per-user settings |
| `0002_asset_categories.py` | Category names, with a starter list |
| `0003_shared_categories.py` | Categories shared by assets and consumables |
| `0004_max_qty_to_hold.py` | Maximum quantity to hold on assets and consumables |
| `0005_attributes.py` | Comma-separated attributes |
| `0006_bin_locations.py` | Named bins, with the starter locations |
| `__init__.py` | Package marker |

Do not edit a migration that has already been applied. Add a new file with `makemigrations` instead.
