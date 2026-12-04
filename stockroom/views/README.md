# Views

Page functions for the store. `urls.py` in the parent folder maps each path to one of these modules. `common.py` holds the role check and the page-size helper used by the others.

## Files

| File | Purpose |
| --- | --- |
| `account.py` | Sign-in, home redirect, and the pages for an account that cannot sign in |
| `dashboard.py` | The operational home page |
| `assets.py` | Asset list, detail, receive, edit, delete, issue, return, label, categories |
| `consumables.py` | Consumable list, detail, receive, edit, delete, and label |
| `movements.py` | Goods in and goods out, including the name search |
| `stocktake.py` | Asset count and the consumable stocktake list |
| `reporting.py` | Store list, attribute catalogue, usage log, and analytics |
| `settings.py` | The signed-in user's own preferences |
| `users.py` | Admin create and edit of accounts |
| `common.py` | `role_required` and `paginate` |
| `__init__.py` | Package marker. The view functions are imported from the modules above |
