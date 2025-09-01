# ERD — Airbnb-like Database

This diagram models core entities and relationships for a simplified Airbnb clone.

```mermaid
erDiagram
    USERS ||--o{ PROPERTIES : hosts
    USERS ||--o{ BOOKINGS : makes
    PROPERTIES ||--o{ BOOKINGS : "is booked in"
    BOOKINGS ||--|| PAYMENTS : "has"
    USERS ||--o{ REVIEWS : writes
    PROPERTIES ||--o{ REVIEWS : receives
    PROPERTIES ||--o{ PROPERTY_IMAGES : has
    PROPERTIES ||--o{ PROPERTY_AMENITIES : has
    AMENITIES ||--o{ PROPERTY_AMENITIES : includes

    USERS {
      int id PK
      varchar name
      varchar email UNIQUE
      varchar password_hash
      varchar role
      timestamptz created_at
    }

    PROPERTIES {
      int id PK
      int host_id FK
      varchar title
      text description
      varchar city
      varchar country
      numeric price_per_night
      numeric cleaning_fee
      int max_guests
      timestamptz created_at
    }

    BOOKINGS {
      int id PK
      int user_id FK
      int property_id FK
      date start_date
      date end_date
      varchar status
      numeric nightly_rate
      numeric total_price
      timestamptz created_at
    }

    PAYMENTS {
      int id PK
      int booking_id FK
      numeric amount
      varchar method
      varchar status
      timestamptz paid_at
    }

    REVIEWS {
      int id PK
      int user_id FK
      int property_id FK
      int rating
      text comment
      timestamptz created_at
    }

    PROPERTY_IMAGES {
      int id PK
      int property_id FK
      text url
      int sort_order
      timestamptz created_at
    }

    AMENITIES {
      int id PK
      varchar name UNIQUE
      text description
      timestamptz created_at
    }

    PROPERTY_AMENITIES {
      int property_id FK
      int amenity_id FK
    }
```

## Notes
- A **User** can be a *guest* (makes bookings) and/or a *host* (owns properties).
- **Booking** connects a guest to a property and holds date range + status.
- **Payment** is 1:1 with a booking (can be extended to 1:N in real systems).
- **Review** is written by a user about a property (unique per user/property).
- **Amenities** are many-to-many with properties via **property_amenities**.
- **Property images** are separate to support sorting and future metadata.