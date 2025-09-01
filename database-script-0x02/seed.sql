-- Seed data for Airbnb-like schema
-- Use explicit ids for clarity in FK references

-- USERS
INSERT INTO users (id, name, email, password_hash, role, created_at) VALUES
  (1, 'Alice Host', 'alice@example.com', 'hash_alice', 'host', NOW() - INTERVAL '60 days'),
  (2, 'Bob Guest', 'bob@example.com', 'hash_bob', 'guest', NOW() - INTERVAL '30 days'),
  (3, 'Carol Both', 'carol@example.com', 'hash_carol', 'host', NOW() - INTERVAL '10 days')
ON CONFLICT DO NOTHING;

-- PROPERTIES
INSERT INTO properties (id, host_id, title, description, city, country, price_per_night, cleaning_fee, max_guests, created_at) VALUES
  (1, 1, 'Sunny Apartment near Bole', '2-bed apartment with fast Wi-Fi.', 'Addis Ababa', 'Ethiopia', 45.00, 10.00, 3, NOW() - INTERVAL '50 days'),
  (2, 3, 'Modern Loft in Nairobi', 'City views, walkable area.', 'Nairobi', 'Kenya', 70.00, 15.00, 2, NOW() - INTERVAL '8 days')
ON CONFLICT DO NOTHING;

-- AMENITIES
INSERT INTO amenities (id, name, description, created_at) VALUES
  (1, 'Wi-Fi', 'High-speed wireless internet', NOW() - INTERVAL '100 days'),
  (2, 'Parking', 'On-site parking', NOW() - INTERVAL '100 days'),
  (3, 'Kitchen', 'Fully equipped kitchen', NOW() - INTERVAL '100 days'),
  (4, 'Washer', 'In-unit laundry', NOW() - INTERVAL '100 days'),
  (5, 'TV', 'Smart TV with streaming', NOW() - INTERVAL '100 days')
ON CONFLICT DO NOTHING;

-- PROPERTY_AMENITIES
INSERT INTO property_amenities (property_id, amenity_id) VALUES
  (1, 1), (1, 3), (1, 5),
  (2, 1), (2, 2), (2, 4)
ON CONFLICT DO NOTHING;

-- PROPERTY_IMAGES
INSERT INTO property_images (id, property_id, url, sort_order, created_at) VALUES
  (1, 1, 'https://example.com/images/property1-1.jpg', 1, NOW() - INTERVAL '49 days'),
  (2, 1, 'https://example.com/images/property1-2.jpg', 2, NOW() - INTERVAL '49 days'),
  (3, 2, 'https://example.com/images/property2-1.jpg', 1, NOW() - INTERVAL '7 days')
ON CONFLICT DO NOTHING;

-- BOOKINGS
-- Assume Bob books Alice's property
INSERT INTO bookings (id, user_id, property_id, start_date, end_date, status, nightly_rate, total_price, created_at) VALUES
  (1, 2, 1, DATE '2025-09-10', DATE '2025-09-15', 'confirmed', 45.00, (5*45.00)+10.00, NOW() - INTERVAL '2 days'),
  (2, 2, 2, DATE '2025-10-01', DATE '2025-10-04', 'pending', 70.00, (3*70.00)+15.00, NOW())
ON CONFLICT DO NOTHING;

-- PAYMENTS
INSERT INTO payments (id, booking_id, amount, method, status, paid_at) VALUES
  (1, 1, (5*45.00)+10.00, 'card', 'paid', NOW() - INTERVAL '1 day')
ON CONFLICT DO NOTHING;

-- REVIEWS
INSERT INTO reviews (id, user_id, property_id, rating, comment, created_at) VALUES
  (1, 2, 1, 5, 'Amazing stay — spotless and great location!', NOW() - INTERVAL '1 day')
ON CONFLICT DO NOTHING;