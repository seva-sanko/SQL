# SQL — Cruise Booking Database (MySQL)

Two-semester SQL coursework. A cruise booking system designed with a full relational schema, implemented in MySQL.

## Database schema

Key tables: `Client`, `TravelAgency`, `TourOperator`, `Vessel`, `VesselType`, `Cruise`, `CruiseType`, `CabinType`

Relations: agencies link operators to vessels and cruises; clients are assigned to cabins per cruise.

## Contents

### Semester 1 — Design & Basic Queries

```
1 сем/
├── 5130201_30002_.../    # ER diagram, entity-relation report
│   ├── main.tex          # LaTeX report source
│   ├── *.drawio          # ER and schema diagrams
│   └── Запросы/          # 9 SQL queries (request_1.sql … request_9.sql)
└── Cruise_report.zip
```

### Semester 2 — Advanced SQL

```
2 сем/
├── View/                 # 4 views (1.sql … 4.sql)
├── Func&Proc/            # stored function + procedure + call examples
├── Admin/                # user creation, admin and viewer privilege sets
├── Users/                # custom user scripts
├── triggers.sql          # trigger-based VesselTypeStats maintenance
├── anomaly.sql           # anomaly demonstration
└── 5130201:30102.tex     # full semester report
```

### Root scripts

| File | Description |
|------|-------------|
| `mysql_cruise_schema.sql` | Full schema DDL — all tables with FK constraints |
| `triggers.sql` | `VesselTypeStats` triggers: INSERT / UPDATE / DELETE on `Vessel` and `VesselType` |
| `My_cruise.py` | Python data generator — populates the DB with realistic test data (200 clients, 50 vessels, 2200 cruises/operator, 80% cabin fill rate) |
| `setup_database.py` | DB setup script |

## Highlights

- **Triggers**: `VesselTypeStats` is a denormalized summary table kept in sync via 7 triggers (after insert/update/delete on both `Vessel` and `VesselType`); the `BEFORE DELETE` trigger blocks removal of a vessel type that still has vessels
- **Views**: aggregated reports over cruises, bookings, and clients
- **Stored function + procedure**: reusable query logic called via `Call.sql`
- **Role-based access**: admin and viewer roles with separate privilege sets

## Setup

```bash
mysql -u root -p < mysql_cruise_schema.sql
python setup_database.py
python My_cruise.py   # generates test data
```
