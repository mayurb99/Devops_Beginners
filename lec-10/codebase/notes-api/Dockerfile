# Same recipe as lecture 6. GitHub Actions will docker build this — not your Windows laptop.

FROM python:3.12-slim

WORKDIR /app
COPY notes-api.py .

RUN useradd --create-home --uid 10001 appuser \
    && chown appuser:appuser /app/notes-api.py
USER appuser

EXPOSE 8080
CMD ["python", "-u", "notes-api.py"]
