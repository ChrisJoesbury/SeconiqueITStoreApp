class BarcodeConverter:
    regex = r"(?=.*\d)[A-Za-z0-9][A-Za-z0-9._\-]{3,63}"

    def to_python(self, value):
        return value

    def to_url(self, value):
        return value
