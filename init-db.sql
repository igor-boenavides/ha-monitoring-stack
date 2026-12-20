-- Purpose: creates the table when the database is initialized for the first time.

-- Table that stores the monitoring metrics
CREATE TABLE IF NOT EXISTS host_metrics (
    id SERIAL PRIMARY KEY,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    cpu_usage DECIMAL(5,2),
    memory_usage DECIMAL(5,2),
    memory_total BIGINT,
    memory_used BIGINT,
    host_ip VARCHAR(50),
    ping_latency DECIMAL(10,2)
);

-- Index to speed up "latest metrics" queries
CREATE INDEX IF NOT EXISTS idx_timestamp ON host_metrics(timestamp DESC);

-- Seed row
INSERT INTO host_metrics (cpu_usage, memory_usage, memory_total, memory_used, host_ip, ping_latency)
VALUES (0.0, 0.0, 0, 0, 'Initializing...', 0.0);