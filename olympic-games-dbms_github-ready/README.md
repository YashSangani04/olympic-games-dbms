# Olympic Games Relational Database System

A fully normalised relational database designed to manage Olympic Games data across countries, athletes, teams, events, venues, and medals.

This project focuses on **database architecture, data integrity, and analytical querying**, not just table creation.

---

## Database Architecture (ER Design)

![ER Diagram](images/PICS/DESC%20Country.png)

The schema is designed using ER modelling principles and translated into a normalised relational structure with strict referential integrity.

---

## What this project demonstrates

- ER → Relational schema translation
- Normalisation and entity relationship design
- Primary & foreign key enforcement
- Stored procedures and triggers for validation
- Analytical SQL queries using joins, grouping, and filtering
- Clean project structure and reproducible setup

---

## Project Structure

| File | Purpose |
|-----|---------|
| `schema.sql` | Complete database schema |
| `seed.sql` | Sample data for testing |
| `queries.sql` | Analytical SQL queries |
| `procedures.sql` | Stored procedures and validation logic |
| `images/` | Output screenshots and ER design |

---

## Setup (MySQL / MariaDB)

```sql
CREATE DATABASE olympics_db;
USE olympics_db;
