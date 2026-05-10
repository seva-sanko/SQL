# SQL — Cruise Booking Database (MySQL)

Two-semester SQL coursework. A cruise booking system designed from scratch with a full relational schema, populated with generated test data, and extended with views, triggers, stored routines, transactions and role-based access.

## Database schema

Core tables and their relationships:

```
CabinType ──┐
VesselType ─┤
            Vessel ──────────────────────────────┐
CruiseType ─┤                                    │
            Cruise ──── CruiseTourAgency ─── TourAgency ─── TravelAgency
                │                                               │
                └── ClientCruiseCabin ─── Client               │
                                                     TourOperator
```

Key entities: `Client`, `TravelAgency`, `TourAgency`, `TourOperator`, `Vessel`, `VesselType`, `Cruise`, `CruiseType`, `CabinType`, `ClientCruiseCabin`

---

## Semester 1 — Design & Basic Queries

**Goal:** design the relational schema, generate test data with Python, write 9 analytical SQL queries.

### Schema design

- Linguistic description (all tables as tuples with types)
- ER diagram (draw.io)
- Entity-relation schema
- Table fill-order diagram (to respect FK constraints)

### Test data generation (`My_cruise.py`)

| Parameter | Value |
|-----------|-------|
| Clients | 200 |
| Vessels | 50 |
| Vessel types | 5 |
| Cruise types | 4 |
| Cabin types | 5 |
| Cabins per vessel | 15–30 |
| Travel agencies | 30 |
| Tour agencies | 80 |
| Cruises per operator | 2200 |
| Cabin fill rate | 80% |

Data inserted in batches of 100 via `mysql-connector-python`.

### Queries (`1 сем/Запросы/`)

| File | Query description |
|------|-------------------|
| `request_1.sql` | Count distinct cruises available through a specific agency with Luxury cabins |
| `request_2.sql` | — |
| `request_3.sql` | — |
| `request_4.sql` | — |
| `request_5.sql` | Find the travel agency with the most affiliated tour agencies (subquery + `HAVING`) |
| `request_6.sql` | — |
| `request_7.sql` | — |
| `request_8.sql` | — |
| `request_9.sql` | Find all travel agencies associated with a specific vessel and client (multi-join) |

---

## Semester 2 — Advanced SQL (MySQL 8.0)

**Goal:** extend the database with views, triggers, stored routines, role-based access, and transaction isolation experiments.

### Views (`2 сем/View/`)

**`cruise_client_count`** — main analytical view:
```sql
CREATE VIEW cruise_client_count AS
SELECT c.cruise_id, c.cruise_name, c.cruise_date,
       COUNT(ccc.client_id) AS clients_count
FROM Cruise c
INNER JOIN ClientCruiseCabin ccc ON c.cruise_id = ccc.cruise_id
GROUP BY c.cruise_id;
```
Used in JOIN queries for reporting. The view is read-only (no direct `UPDATE` possible).

4 queries on top of the view: simple select, filtered, joined with vessel data, aggregated.

### Triggers (`triggers.sql`, `2 сем/`)

A system of **7 triggers** maintaining the `VesselTypeStats` summary table in sync with `Vessel` and `VesselType`:

| Trigger | Event | Action |
|---------|-------|--------|
| `after_vessel_insert` | INSERT on `Vessel` | increment count for vessel type |
| `after_vessel_delete` | DELETE on `Vessel` | decrement count |
| `after_vessel_update` | UPDATE on `Vessel` | redistribute between old/new types |
| `after_vesseltype_insert` | INSERT on `VesselType` | add row with count = 0 |
| `before_vesseltype_delete` | BEFORE DELETE on `VesselType` | block if vessels of this type exist (`SIGNAL SQLSTATE '45000'`) |
| `after_vesseltype_delete` | DELETE on `VesselType` | remove stats row |
| `after_vesseltype_update` | UPDATE on `VesselType` | sync class name in stats |

### Stored function (`Func&Proc/Function.sql`)

```sql
CREATE FUNCTION format_name(last_name, first_name, patronymic)
RETURNS VARCHAR(100) DETERMINISTIC
-- Returns: "Фамилия И. О."
```

Applied to an `Employee` table (name, surname, patronymic, position, start date).

### Stored procedure (`Func&Proc/Procedure.sql`)

```sql
CREATE PROCEDURE LinkOperatorToAgency(
    IN operator_name VARCHAR(100),
    IN agency_name   VARCHAR(100)
)
```

Upserts a `TourOperator`–`TravelAgency` link: finds or creates both entities, updates the FK, and returns a status message (`'НОВАЯ ТУРФИРМА И НОВЫЙ ТУРОПЕРАТОР'`, etc.).

### Role-based access (`Admin/`, `Users/`)

| Role | Privileges |
|------|-----------|
| `cruise_viewer` | `SELECT` on `cruise_client_count` view only |
| `cruise_admin` | `SELECT/INSERT/UPDATE/DELETE` on `Vessel`, `Cruise`, `ClientCruiseCabin`, `Client` + `SELECT` on view |

### Transactions (`2 сем/anomaly.sql`)

Demonstrates **dirty read** anomaly at `READ UNCOMMITTED` isolation level using the two users above: `cruise_viewer` sees uncommitted changes made by `cruise_admin`.

---

## Setup

```bash
mysql -u root -p < mysql_cruise_schema.sql
python setup_database.py
python My_cruise.py        # generates all test data
```

Requires: MySQL 8.0, Python 3.8+, `mysql-connector-python`.
