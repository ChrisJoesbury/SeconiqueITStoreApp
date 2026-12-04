# Stockroom

The Django application for the IT store. Models, forms, stock rules, pages, templates, and tests all live here.

## Files

| File | Purpose |
| --- | --- |
| `models.py` | Assets, consumables, usage, categories, bin locations, and per-user settings |
| `forms.py` | Receipt, issue, scan, user, and settings forms, including barcode, date, and emoji checks |
| `services.py` | Barcode allocation, labels, and the stock movements that write the database |
| `views/` | Page functions, grouped by area of the store |
| `urls.py` | Paths for the store, from login through to reports |
| `roles.py` | Admin, Standard, Reporting, and Assignee |
| `barcodes.py` | Code 128 SVG used on labels |
| `converters.py` | URL pattern for a barcode |
| `admin.py` | Django admin registration |
| `apps.py` | App config. Registers the barcode converter and user-setting signal |
| `signals.py` | Creates a settings row for a new user, and the four store groups after migrate |
| `context_processors.py` | Role and settings values added to every template |
| `tests.py` | Django test suite. It builds its own database and does not change `db.sqlite3` |

## Folders

| Path | Purpose |
| --- | --- |
| `migrations/` | Schema changes applied by `manage.py migrate` |
| `templates/` | HTML |
| `static/` | CSS, JavaScript, and logos |
