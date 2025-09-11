-- Initial query (before optimization)
SELECT b.id AS booking_id, u.name, p.name AS property_name, pay.amount
FROM bookings b
JOIN users u ON b.user_id = u.id
JOIN properties p ON b.property_id = p.id
JOIN payments pay ON b.id = pay.booking_id
WHERE b.start_date >= '2025-01-01'
  AND b.start_date <= '2025-12-31';

-- Analyze query performance
EXPLAIN SELECT b.id AS booking_id, u.name, p.name AS property_name, pay.amount
FROM bookings b
JOIN users u ON b.user_id = u.id
JOIN properties p ON b.property_id = p.id
JOIN payments pay ON b.id = pay.booking_id
WHERE b.start_date >= '2025-01-01'
  AND b.start_date <= '2025-12-31';
