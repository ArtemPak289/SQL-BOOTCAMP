# PostgreSQL Advanced Database Engineering & Analytics

Twelve PostgreSQL modules with 100 exercises, from a first join to a
two-session deadlock and historical currency conversion.

## Run all exercises

Use Python 3.10+ and a **disposable PostgreSQL database** with permission
to create schemas. The examples include writes, transaction conflicts
and an intentional deadlock. Do not run them against production data.

```sh
python -m venv .venv
. .venv/bin/activate
python -m pip install 'psycopg[binary]>=3.1,<4'
export DATABASE_URL=postgresql://localhost/bootcamp_test
python verify.py
```

The runner loads each module’s own model. It rolls back single-session
changes and drops the temporary schemas used by the concurrency tests.
It checks execution plus selected results for tours, audit events,
Fibonacci numbers, sequence values and transaction isolation. The server
log will show the expected serialization failure and deadlock.

---

## 🍕 Database Schema (Pizza Delivery System)

The database model represents a pizza delivery system tracking customers, pizzerias, menu offerings, pizzeria visits, and order records.

```mermaid
erDiagram
    PERSON {
        bigint id PK
        varchar name
        integer age
        varchar gender
        varchar address
    }
    PIZZERIA {
        bigint id PK
        varchar name
        numeric rating
    }
    MENU {
        bigint id PK
        bigint pizzeria_id FK
        varchar pizza_name
        numeric price
    }
    PERSON_VISITS {
        bigint id PK
        bigint person_id FK
        bigint pizzeria_id FK
        date visit_date
    }
    PERSON_ORDER {
        bigint id PK
        bigint person_id FK
        bigint menu_id FK
        date order_date
    }

    PIZZERIA ||--o{ MENU : "offers"
    PERSON ||--o{ PERSON_VISITS : "visits"
    PIZZERIA ||--o{ PERSON_VISITS : "receives"
    PERSON ||--o{ PERSON_ORDER : "places"
    MENU ||--o{ PERSON_ORDER : "contains"
```

---

## 📂 Portfolio Structure

This portfolio is divided into 12 structured modules, each dedicated to a distinct SQL engineering topic:

| Module | Name | Focus & Key Concepts |
| :--- | :--- | :--- |
| **01** | [Relational SQL Basics](./01-Relational-Data-Model-and-SQL-Basics) | Basic selects, logical operators, filters, date operations, and simple ordering. |
| **02** | [Data Retrieval & Joins](./02-Data-Retrieval-and-Joins) | INNER JOINs, LEFT/RIGHT JOINs, FULL JOINs, cross joins, and set operations (`UNION`, `INTERSECT`, `EXCEPT`). |
| **03** | [Advanced Data Retrieval](./03-Advanced-Data-Retrieval) | Complex JOIN conditions, subqueries in `FROM`/`SELECT` clauses, and dynamic ordering. |
| **04** | [Data Manipulation Language](./04-Data-Manipulation-Language-DML) | Advanced `INSERT`, `UPDATE`, and `DELETE` queries, subquery-based modifications, and cascading. |
| **05** | [Database Snapshots & History](./05-Database-Snapshots-and-History) | Lateral joins, union subqueries, historical records, and timeline reconstruction. |
| **06** | [Travelling Salesperson Problem](./06-The-Travelling-Salesperson-Problem-in-SQL) | Graph traversal, pathfinding, and solving TSP recursively inside pure SQL. |
| **07** | [Indexing & Performance Tuning](./07-Database-Indexing-and-Performance-Tuning) | B-tree index creation, execution plan analysis (`EXPLAIN ANALYZE`), and query optimization. |
| **08** | [Data Aggregation & Analysis](./08-Data-Aggregation-and-Analysis) | Grouping sets, `GROUP BY`, `HAVING`, filter operations, and aggregation functions. |
| **09** | [Online Analytical Processing](./09-On-Line-Analytical-Processing-OLAP) | Window functions, rolling aggregates, `CUBE`, `ROLLUP`, and partition analysis. |
| **10** | [Transaction Isolation & Concurrency](./10-Transaction-Isolation-Levels-and-Concurrency) | Dirty reads, phantom reads, non-repeatable reads, lock behaviors, and custom session isolation testing. |
| **11** | [Functions, Procedures & Triggers](./11-Stored-Functions-Procedures-and-Triggers) | PL/pgSQL stored procedures, user-defined functions (UDFs), triggers, and audit logging. |
| **12** | [Data Warehouse & ETL](./12-Data-Warehouse-Fundamentals-and-ETL) | Dimensional modeling, ETL staging queries, metadata-driven aggregates, and data warehouse patterns. |

---

## 🚀 Featured SQL Solutions & Case Studies

### 1. Solving the Travelling Salesperson Problem (TSP) recursively in SQL
Using PostgreSQL Common Table Expressions (CTEs), we recursively walk a directed graph of cities and flight costs to find the shortest Hamiltonian path visiting all nodes:

```sql
WITH RECURSIVE graph_paths AS (
    -- Anchor member: Start at Point 'a'
    SELECT 
        ARRAY['a']::varchar[] AS path, 
        'a'::varchar AS current_node, 
        0 AS total_cost
    UNION ALL
    -- Recursive member: Traverse connections
    SELECT 
        gp.path || f.arrival_char,
        f.arrival_char,
        gp.total_cost + f.cost
    FROM graph_paths gp
    JOIN flights f ON gp.current_node = f.departure_char
    WHERE NOT (f.arrival_char = ANY(gp.path)) -- Prevent visiting cycles
)
SELECT total_cost, path 
FROM graph_paths 
WHERE array_length(path, 1) = 4 AND 'd' = ANY(path) -- Ensure all nodes are visited
ORDER BY total_cost ASC 
LIMIT 1;
```

### 2. Transaction Isolation Level Verification
Module 10 tracks concurrent PostgreSQL session behavior, demonstrating anomalies like **Phantom Reads** and **Serialization Failures** under different isolation levels (e.g., `READ COMMITTED` vs `SERIALIZABLE`):

```sql
-- Session #1
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
UPDATE pizzeria SET rating = 4.8 WHERE name = 'Dominos';
COMMIT;

-- Session #2 (Fails with serialization anomaly if trying to modify overlapping rows concurrently)
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
SELECT SUM(rating) FROM pizzeria;
-- Attempt update...
UPDATE pizzeria SET rating = 4.5 WHERE rating > 4.0;
COMMIT; -- Throws ERROR: could not serialize access due to read/write dependencies among transactions
```

### 3. PL/pgSQL Triggers & Audit Logging
An automated auditing system that records state transitions and timestamps on sensitive database modifications:

```sql
CREATE OR REPLACE FUNCTION audit_person_changes()
RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'UPDATE') THEN
        INSERT into person_audit_log (person_id, old_name, new_name, modified_at)
        VALUES (OLD.id, OLD.name, NEW.name, CURRENT_TIMESTAMP);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
```

---

## 🛠️ Local Setup & Schema Initialization

To seed the database schema locally using pgAdmin, DataGrip, or raw `psql`:

1. **Install PostgreSQL**: Ensure you have PostgreSQL 14+ installed and running.
2. **Create Database**:
   ```sql
   CREATE DATABASE pizza_delivery_db;
   ```
3. **Run Schema Model Script**:
   Navigate to the first module's materials folder and apply the initialization script:
   ```bash
   psql -U postgres -d pizza_delivery_db -f 01-Relational-Data-Model-and-SQL-Basics/materials/model.sql
   ```
4. **Browse Modules**: Explore the subdirectories to inspect specific queries and execute them against your local database.