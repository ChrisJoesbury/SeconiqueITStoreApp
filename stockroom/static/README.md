# Static

Static files for the stockroom app. Django only serves files that sit inside an app namespace folder, so the CSS, JavaScript, and logos are under `stockroom/` rather than directly in this directory.

Templates load them with `{% static 'stockroom/...' %}`.

## Contents

| Path | Purpose |
| --- | --- |
| `stockroom/css/` | Stylesheet |
| `stockroom/js/` | Browser checks on forms |
| `stockroom/img/` | Seconique logos |
