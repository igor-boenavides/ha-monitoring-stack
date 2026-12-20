# Purpose: builds the custom image for the monitoring agent.

FROM python:3.11-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    iputils-ping \
    procps \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
RUN pip install --no-cache-dir psycopg2-binary

# Copy the monitoring script
COPY monitor.py .

# Make the script executable
RUN chmod +x monitor.py

CMD ["python", "-u", "monitor.py"]