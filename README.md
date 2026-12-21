
# PostgreSQL Practice Lab

A structured collection of PostgreSQL exercises, practical SQL queries, and database design concepts — from fundamentals to advanced topics.

This repository documents my hands-on learning journey with PostgreSQL, focusing on writing efficient SQL queries, designing relational databases, understanding table relationships, and working with real-world data.

## Project Overview

### Bookstore Management Database

The primary practice project is a Bookstore Management Database designed to explore relational database concepts through three interconnected tables.

**Database:** `bookstore_db`

| Table | Description |
|---|---|
| `customers` | Stores customer information and contact details. |
| `books` | Manages book information, categories, prices, and stock. |
| `orders` | Records customer orders and maintains relationships with customers and books. |

### Database Relationships

- One customer can place multiple orders.
- One book can appear in multiple orders.
- Each order belongs to one customer and one book.

## Repository Structure

```text
postgresql-practice-lab/
│
├── README.md
│
├── 01-database/
│   ├── 01-create-database.sql
│   ├── 02-schema.sql
│   └── 03-seed-data.sql
│
├── 02-basic-queries/
│   ├── 01-select-alias-sort-pagination.sql
│   ├── 02-where-and-filtering.sql
│   └── 03-patterns-and-scalar-functions.sql
│
├── 03-aggregate-and-grouping/
│   └── 01-aggregate-group-by-having.sql
│
├── 04-joins/
│   ├── 01-inner-join.sql
│   └── 02-outer-and-other-joins.sql
│
├── 05-subqueries/
│   └── 01-subquery-in-exists.sql
│
├── 06-functions-and-procedures/
│   ├── 01-functions.sql
│   └── 02-procedures.sql
│
├── 07-data-modification/
│   └── 01-update-delete.sql
│
├── 08-table-structure/
│   └── 01-alter-table.sql
│
└── 09-extra-practice/
    └── README.md
```

## Topics Covered

### 1. Database Design & Fundamentals
- Database and table creation
- Data types and constraints
- Primary Keys and Foreign Keys
- Identity columns
- Inserting sample records

### 2. Basic SQL Queries
- SELECT and DISTINCT
- Column aliases
- WHERE, AND, OR, and NOT
- IN and BETWEEN
- ORDER BY, LIMIT, and OFFSET
- LIKE and ILIKE
- String and scalar functions
- COALESCE and NULL handling

### 3. Aggregate Functions & Grouping
- COUNT, SUM, AVG, MIN, and MAX
- GROUP BY
- HAVING
- Aggregate-based reporting

### 4. SQL Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN
- CROSS JOIN
- NATURAL JOIN

### 5. Subqueries
- Scalar subqueries
- IN and NOT IN
- EXISTS
- Subqueries in SELECT and WHERE

### 6. Functions & Procedures
- Creating custom SQL functions
- Function parameters and return types
- PL/pgSQL procedures
- Calling and managing database functions

### 7. Data Modification
- UPDATE statements
- DELETE statements
- Conditional data modification
- Understanding foreign key restrictions

### 8. Table Structure & Constraints
- ALTER TABLE
- ADD and DROP COLUMN
- RENAME COLUMN and TABLE
- Modifying column data types
- DEFAULT, NOT NULL, UNIQUE, and CHECK constraints

## Getting Started

### Prerequisites

Make sure you have the following installed:

- PostgreSQL
- pgAdmin or Beekeeper Studio
- Git (optional, for cloning the repository)

### Installation & Setup

**Step 1 — Clone the repository**

```bash
git clone https://github.com/asikforge/postgresql-practice-lab.git
```

**Step 2 — Navigate to the project directory**

```bash
cd postgresql-practice-lab
```

**Step 3 — Create the database**

Connect to an existing PostgreSQL database and execute:

```sql
CREATE DATABASE bookstore_db;
```

**Step 4 — Connect to the database**

Select `bookstore_db` in your PostgreSQL client.

**Step 5 — Create the tables**

Execute:

`01-database/02-schema.sql`

**Step 6 — Insert sample data**

Execute:

`01-database/03-seed-data.sql`

**Step 7 — Start practicing**

Explore the SQL files in numerical order, beginning with basic queries and progressing toward advanced concepts.

> Note: `01-create-database.sql` is optional. Run it while connected to another database, not inside a transaction.

## Important Notes

- The SQL scripts are organized for learning and practical experimentation.
- Execute schema and seed files before running the related query exercises.
- Review SELECT results before executing UPDATE or DELETE statements.
- Some scripts modify the database structure. Use a dedicated practice database.
- NATURAL JOIN is included for educational purposes; explicit JOIN conditions are generally preferred.
- Additional exercises involving students, courses, enrollments, and triggers are maintained separately where their complete schema is not yet available.

## Learning Goals

Through this repository, I aim to:

- Build a strong foundation in SQL and PostgreSQL.
- Understand relational database design and relationships.
- Improve query-writing and problem-solving skills.
- Learn database functions, procedures, and advanced querying techniques.
- Develop practical database knowledge for backend development.

## Author

**Md. Asik**

- GitHub: [@asikforge](https://github.com/asikforge)

---

*This repository is part of my continuous learning journey in PostgreSQL, SQL, and backend development.*
