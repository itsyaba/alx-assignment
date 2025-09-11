# Performance Monitoring Report

## Tools Used
- `EXPLAIN ANALYZE`
- `SHOW PROFILE` (MySQL)

## Findings
- Slow queries on `bookings.user_id` and `payments.booking_id`.

## Changes Made
- Added indexes to bookings and payments tables.
- Adjusted schema for partitioning on start_date.

## Results
- Execution times reduced significantly.
- Query planner now uses index scans instead of full scans.
