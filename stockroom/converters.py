class BarcodeConverter:
    # New barcodes are checked on the form. The address also has to open a
    # barcode already stored, including one saved before that check.
    regex = r"[^/]{1,64}"

    def to_python(self, value):
        return value

    def to_url(self, value):
        return value
