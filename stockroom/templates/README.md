# Templates

HTML for the store. Django looks up templates as `stockroom/<name>.html`, so the pages sit in the `stockroom/` namespace folder rather than directly here.

`base.html` is the signed-in shell: top bar, messages, and the script tag for form checks. Other pages extend it.
