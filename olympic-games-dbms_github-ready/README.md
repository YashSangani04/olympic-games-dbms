# Olympic Games DBMS (Solo Project)

A relational database system modelling Olympic Games data across **countries, teams, athletes, coaches, venues, events, and medals**.

This project demonstrates:
- **ER modelling** and **normalised relational design**
- **Primary/foreign keys** and referential integrity constraints
- **Triggers / stored procedures** for validation and workflow automation
- **SQL analytics queries** (joins, aggregation, filtering)

## Schema Overview
Tables include:
- `Country`, `Teams`, `Athletes`, `Coach`
- `Venues`, `Events`, `Medals`
- `Total_Medals`, `Collected`

## How to run (MySQL / MariaDB)
1. Create an empty database:
   ```sql
   CREATE DATABASE olympics;
   USE olympics;
   ```
2. Create tables:
   ```sql
   SOURCE schema.sql;
   ```
3. Load sample data:
   ```sql
   SOURCE seed.sql;
   ```
4. Run analytical queries:
   ```sql
   SOURCE queries.sql;
   ```

## Key Features
- **Procedures:** see `procedures.sql` for stored procedures (e.g., assigning coach to team with validation)
- **Queries:** see `queries.sql` for sample analytical questions and SQL solutions

## Notes
This repository contains a **sanitised** version of the original university submission (personal identifiers removed).


## Screenshots
A few query/procedure outputs and table descriptions are provided in `images/`.
