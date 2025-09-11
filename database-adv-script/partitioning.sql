-- Create partitioned table by start_date (PostgreSQL example)
CREATE TABLE bookings_partitioned (
  id SERIAL PRIMARY KEY,
  user_id INT,
  property_id INT,
  start_date DATE,
  end_date DATE
) PARTITION BY RANGE (start_date);

CREATE TABLE bookings_2025 PARTITION OF bookings_partitioned
  FOR VALUES FROM ('2025-01-01') TO ('2025-12-31');

CREATE TABLE bookings_2026 PARTITION OF bookings_partitioned
  FOR VALUES FROM ('2026-01-01') TO ('2026-12-31');
