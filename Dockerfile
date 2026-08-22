FROM python:3.12-slim

WORKDIR /app

# Update Debian packages
RUN apt-get update \
    && apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user
RUN useradd --create-home --shell /usr/sbin/nologin appuser

# Copy application with correct ownership
COPY --chown=appuser:appuser app/app.py .

# Run as non-root user
USER appuser

EXPOSE 8000

CMD ["python", "app.py"]