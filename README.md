# ALX Airbnb Database — DataScape: Mastering Database Design

Production-style relational schema for an Airbnb-like system. Includes:
- ER diagram (Mermaid) + narrative (`ERD/requirements.md`)
- Normalization to 3NF (`normalization.md`)
- DDL schema for PostgreSQL (`database-script-0x01/schema.sql`)
- Seed data (`database-script-0x02/seed.sql`)

## Quickstart (PostgreSQL)

```bash
# 1) Create a fresh database
createdb airbnb_db || true

# 2) Apply schema
psql -d airbnb_db -f database-script-0x01/schema.sql

# 3) Seed sample data
psql -d airbnb_db -f database-script-0x02/seed.sql

# 4) Peek around
psql -d airbnb_db -c "\dt"
psql -d airbnb_db -c "SELECT * FROM properties LIMIT 5;"
```