# PostgreSQL Practice Lab

A beginner-friendly PostgreSQL practice repository covering database design, sample data, and SQL queries from basic to advanced topics.

## Project: Bookstore Database

The main practice project uses three related tables:

- `customers` — customer information
- `books` — book catalogue and stock
- `orders` — customer orders, linked to customers and books

## Folder structure

```text
postgresql-practice-lab/
├── README.md
├── 01-database/
│   ├── 01-create-database.sql
│   ├── 02-schema.sql
│   └── 03-seed-data.sql
├── 02-basic-queries/
│   ├── 01-select-alias-sort-pagination.sql
│   ├── 02-where-and-filtering.sql
│   └── 03-patterns-and-scalar-functions.sql
├── 03-aggregate-and-grouping/
│   └── 01-aggregate-group-by-having.sql
├── 04-joins/
│   ├── 01-inner-join.sql
│   └── 02-outer-and-other-joins.sql
├── 05-subqueries/
│   └── 01-subquery-in-exists.sql
├── 06-functions-and-procedures/
│   ├── 01-functions.sql
│   └── 02-procedures.sql
├── 07-data-modification/
│   └── 01-update-delete.sql
├── 08-table-structure/
│   └── 01-alter-table.sql
└── 09-extra-practice/
    └── README.md
```

## How to run

1. Create a PostgreSQL database named `bookstore_db` (or use an existing database).
2. Connect to `bookstore_db` in pgAdmin, Beekeeper Studio, or `psql`.
3. Run `01-database/02-schema.sql`.
4. Run `01-database/03-seed-data.sql`.
5. Run the query files in folder order. Query files are learning examples; run individual statements as needed.
6. Run data-changing scripts only after checking the matching `SELECT` statement.

`01-create-database.sql` is optional and must be run while connected to a different database, because PostgreSQL does not allow `CREATE DATABASE` inside a transaction.

## Important notes

- The schema uses `first_name`; do not rename it unless you also update every query that references it.
- `UPDATE`, `DELETE`, and `ALTER TABLE` files change your database. Use a practice database and read the comments first.
- `NATURAL JOIN` is included for learning, but explicit `JOIN ... ON` is usually safer.
- The source notes also contained incomplete trigger code and unrelated `students/courses/enrollments` exercises. Those are not mixed into the working Bookstore scripts. See `09-extra-practice/README.md`.
