# Normalization to 3NF — Rationale and Steps

Target: **3rd Normal Form (3NF)** for a clean, scalable schema.

## 1NF — Atomic columns, no repeating groups
- Split list-like fields into join tables (e.g., `property_amenities` instead of a CSV list on `properties`).
- Keep attributes atomic: no JSON blobs for core search fields (e.g., city, country, price).

## 2NF — Full dependency on the whole key
- All tables use a single-column surrogate primary key (`id`) **except** the pure join table `property_amenities`, where the composite key `(property_id, amenity_id)` ensures full dependency on the whole key.
- In `bookings`, non-key columns (dates, status, totals) depend on `id` only — no partial dependencies.

## 3NF — No transitive dependencies
- Do **not** duplicate user data on `properties` or `bookings` — keep only `host_id` and `user_id` foreign keys.
- Do **not** store derived attributes that depend on other non-key attributes:
  - `total_price` can be derived but is stored as a snapshot for performance; business logic ensures it reflects `nightly_rate` * number of nights + fees at booking time.
- Avoid storing `host_name`, `property_city` on other tables; join when needed.

## Additional Integrity Rules
- `bookings.end_date` must be strictly greater than `start_date`.
- `reviews.rating` must be between 1 and 5.
- Users cannot review the same property more than once → unique `(user_id, property_id)`.
- Positive pricing/fees and guest limits are enforced by `CHECK` constraints.

These choices keep the core in **3NF**, while allowing pragmatic denormalizations (e.g., `total_price`) where performance and business logic require snapshots.