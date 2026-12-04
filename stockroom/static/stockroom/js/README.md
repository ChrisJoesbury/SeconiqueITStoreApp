# JavaScript

`validation.js` runs in the browser on forms marked `data-validate` or `data-confirm`. `base.html` loads it as `stockroom/js/validation.js`.

It checks required fields, the barcode pattern, date order, date range, and emoji on the stock text fields. A form with `data-confirm` asks before it submits. The generate-label button is excluded from that check so a label can be printed before the rest of the receipt is filled in.

The server repeats these checks. The script only stops a bad value from being posted.
