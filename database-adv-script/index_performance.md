# Index Performance Report

## Before Indexing
- Query: `SELECT * FROM bookings WHERE user_id = 5;`
- Execution time: ~120ms (example)

## After Indexing
- Execution time: ~15ms (example)

✅ Improvement: Significant speedup due to index on `user_id`.
