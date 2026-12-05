FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

RUN addgroup --system app && adduser --system --ingroup app app \
    && command -v setpriv

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN python manage.py collectstatic --noinput \
    && chown -R app:app /app

COPY entrypoint.sh /entrypoint.sh
RUN sed -i 's/\r$//' /entrypoint.sh && chmod +x /entrypoint.sh

# Render mounts /var/data as root and sets no-new-privileges, so sudo cannot
# change the owner. The entrypoint starts as root, gives that directory to
# app, then drops privileges before Gunicorn. See .trivyignore.
USER root

ENTRYPOINT ["/entrypoint.sh"]
