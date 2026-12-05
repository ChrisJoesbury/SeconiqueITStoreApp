FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

RUN addgroup --system app && adduser --system --ingroup app app \
    && apt-get update \
    && apt-get install -y --no-install-recommends sudo \
    && rm -rf /var/lib/apt/lists/* \
    && printf '%s\n' 'app ALL=(root) NOPASSWD: /bin/mkdir -p /var/data, /bin/cp /app/db.sqlite3 /var/data/db.sqlite3, /bin/chown -R app /var/data' > /etc/sudoers.d/app-disk \
    && chmod 440 /etc/sudoers.d/app-disk

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN python manage.py collectstatic --noinput \
    && chown -R app:app /app

COPY entrypoint.sh /entrypoint.sh
RUN sed -i 's/\r$//' /entrypoint.sh && chmod +x /entrypoint.sh

USER app

ENTRYPOINT ["/entrypoint.sh"]
