# Purpose: builds the custom image for the web server.

FROM python:3.11-slim

WORKDIR /app

# Install dependencies
RUN pip install --no-cache-dir flask psycopg2-binary gunicorn

# Copy application files
COPY app.py .
COPY templates templates/

# Expose port 80
EXPOSE 80

# Run the application with Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:80", "--workers", "2", "app:app"]