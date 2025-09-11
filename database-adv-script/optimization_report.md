# Query Optimization Report

## Initial Query
- Joins multiple tables without indexes.

## Issues Found
- Sequential scans on bookings and payments tables.

## Optimization Applied
- Added indexes on `bookings.user_id`, `bookings.property_id`, `payments.booking_id`.

## After Optimization
- Execution time reduced significantly (example: 200ms → 40ms).
