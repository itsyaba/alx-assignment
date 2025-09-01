-- PostgreSQL DDL for Airbnb-like schema
-- Safe re-runs in dev:
CREATE SCHEMA IF NOT EXISTS public;

-- Drop existing tables (dev only) in dependency order
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name='property_amenities') THEN
        EXECUTE 'DROP TABLE IF EXISTS property_amenities CASCADE';
    END IF;
    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name='property_images') THEN
        EXECUTE 'DROP TABLE IF EXISTS property_images CASCADE';
    END IF;
    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name='reviews') THEN
        EXECUTE 'DROP TABLE IF EXISTS reviews CASCADE';
    END IF;
    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name='payments') THEN
        EXECUTE 'DROP TABLE IF EXISTS payments CASCADE';
    END IF;
    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name='bookings') THEN
        EXECUTE 'DROP TABLE IF EXISTS bookings CASCADE';
    END IF;
    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name='amenities') THEN
        EXECUTE 'DROP TABLE IF EXISTS amenities CASCADE';
    END IF;
    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name='properties') THEN
        EXECUTE 'DROP TABLE IF EXISTS properties CASCADE';
    END IF;
    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name='users') THEN
        EXECUTE 'DROP TABLE IF EXISTS users CASCADE';
    END IF;
END $$;

CREATE TABLE users (
    id              SERIAL PRIMARY KEY,
    name            VARCHAR(100) NOT NULL,
    email           VARCHAR(150) NOT NULL UNIQUE,
    password_hash   VARCHAR(255) NOT NULL,
    role            VARCHAR(50) NOT NULL DEFAULT 'guest', -- guest | host | admin
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE properties (
    id               SERIAL PRIMARY KEY,
    host_id          INT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    title            VARCHAR(200) NOT NULL,
    description      TEXT,
    city             VARCHAR(120) NOT NULL,
    country          VARCHAR(120) NOT NULL,
    price_per_night  NUMERIC(10,2) NOT NULL CHECK (price_per_night >= 0),
    cleaning_fee     NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (cleaning_fee >= 0),
    max_guests       INT NOT NULL DEFAULT 1 CHECK (max_guests > 0),
    created_at       TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_properties_host ON properties(host_id);
CREATE INDEX idx_properties_location ON properties(country, city);

CREATE TABLE bookings (
    id             SERIAL PRIMARY KEY,
    user_id        INT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    property_id    INT NOT NULL REFERENCES properties(id) ON DELETE RESTRICT,
    start_date     DATE NOT NULL,
    end_date       DATE NOT NULL,
    status         VARCHAR(30) NOT NULL DEFAULT 'pending', -- pending | confirmed | cancelled | completed
    nightly_rate   NUMERIC(10,2) NOT NULL CHECK (nightly_rate >= 0),
    total_price    NUMERIC(10,2) NOT NULL CHECK (total_price >= 0),
    created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK (end_date > start_date)
);

CREATE INDEX idx_bookings_property_dates ON bookings(property_id, start_date, end_date);
CREATE INDEX idx_bookings_user ON bookings(user_id);

CREATE TABLE payments (
    id           SERIAL PRIMARY KEY,
    booking_id   INT NOT NULL UNIQUE REFERENCES bookings(id) ON DELETE CASCADE,
    amount       NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    method       VARCHAR(40) NOT NULL, -- card | mobile_money | bank_transfer | cash
    status       VARCHAR(30) NOT NULL DEFAULT 'pending', -- pending | paid | failed | refunded
    paid_at      TIMESTAMPTZ
);

CREATE TABLE reviews (
    id           SERIAL PRIMARY KEY,
    user_id      INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    property_id  INT NOT NULL REFERENCES properties(id) ON DELETE CASCADE,
    rating       INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment      TEXT,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (user_id, property_id)
);

CREATE INDEX idx_reviews_property ON reviews(property_id);

CREATE TABLE amenities (
    id           SERIAL PRIMARY KEY,
    name         VARCHAR(100) NOT NULL UNIQUE,
    description  TEXT,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE property_amenities (
    property_id  INT NOT NULL REFERENCES properties(id) ON DELETE CASCADE,
    amenity_id   INT NOT NULL REFERENCES amenities(id) ON DELETE RESTRICT,
    PRIMARY KEY (property_id, amenity_id)
);

CREATE TABLE property_images (
    id           SERIAL PRIMARY KEY,
    property_id  INT NOT NULL REFERENCES properties(id) ON DELETE CASCADE,
    url          TEXT NOT NULL,
    sort_order   INT NOT NULL DEFAULT 1 CHECK (sort_order >= 1),
    created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Helpful views (optional)
CREATE OR REPLACE VIEW v_property_summary AS
SELECT
  p.id AS property_id,
  p.title,
  p.city,
  p.country,
  p.price_per_night,
  p.max_guests,
  u.name AS host_name
FROM properties p
JOIN users u ON u.id = p.host_id;