# PostgreSQL Self-Study

A hands-on PostgreSQL learning repository organized into progressive lessons covering database fundamentals, CRUD operations and querying, and relational modeling, aggregations, indexing, and transactions.

## Prerequisites

- **PostgreSQL** installed locally (or running via Docker / a managed instance)
- **`psql`** CLI (or a GUI client such as pgAdmin, DBeaver, or VS Code SQL extensions)
- The `pgcrypto` extension (enabled in the seed/setup scripts via `CREATE EXTENSION IF NOT EXISTS pgcrypto;`) for `gen_random_uuid()`

## Getting Started

1. Connect to PostgreSQL using `psql`:
   ```bash
   psql -U postgres
   ```
2. Create and connect to a practice database (see `LS_01/1_database.sql`):
   ```sql
   CREATE DATABASE first_db;
   \c first_db
   ```
3. Run any lesson file in `psql` with `\i`:
   ```sql
   \i LS_01/2_schema.sql
   ```
   Or execute a file directly from your terminal:
   ```bash
   psql -U postgres -d first_db -f LS_02/1_concepts_base_file.sql
   ```

> **Tip:** Run the setup/seed file at the start of each lesson (`LS_01/2_schema.sql`, `LS_02/1_concepts_base_file.sql`, and `LS_03/1_reset_and_seed_relationshipe.sql`) before executing the subsequent scripts in that folder.

---

## Lesson Structure

### `LS_01` — Databases, Schemas, Tables, Data Types & Constraints

Introduces PostgreSQL structure, schemas (`basics`), core and advanced data types, and table constraints.

| # | File | Topics Covered |
|---|------|----------------|
| 1 | [1_database.sql](./LS_01/1_database.sql) | Creating databases (`CREATE DATABASE`) and essential `psql` meta-commands |
| 2 | [2_schema.sql](./LS_01/2_schema.sql) | Creating schemas (`basics`), enabling `pgcrypto`, inspecting `information_schema.schemata` |
| 3 | [3_table.sql](./LS_01/3_table.sql) | Dropping/creating tables (`basics.students`), `SERIAL PRIMARY KEY`, `NOT NULL`, `UNIQUE` |
| 4 | [4_insert_data.sql](./LS_01/4_insert_data.sql) | Inserting initial rows with `INSERT INTO` and querying with `SELECT *` |
| 5 | [5_datatype.sql](./LS_01/5_datatype.sql) | Common data types (`VARCHAR`, `TEXT`, `INTEGER`, `BIGINT`, `DEFAULT`) |
| 6 | [6_other_dtattypes.sql](./LS_01/6_other_dtattypes.sql) | `UUID` (`gen_random_uuid()`), `JSONB`, and `TIMESTAMP` (`basics.app_event`) |
| 7 | [7_null_empty_string_zero.sql](./LS_01/7_null_empty_string_zero.sql) | Distinguishing `NULL`, empty string (`''`), and `0` |
| 8 | [8_constraints.sql](./LS_01/8_constraints.sql) | Table constraints: `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, `BOOLEAN` |
| 9 | [9_primary_key.sql](./LS_01/9_primary_key.sql) | Primary keys and `NUMERIC(10, 2)` precision (`basics.sales`) |

---

### `LS_02` — CRUD Operations, Filtering, Sorting & Pagination

Uses a `products` inventory table (`UUID` primary keys, `NUMERIC`, `CHECK` constraints, `sku`, `is_active`) to practice querying and data manipulation.

| # | File | Topics Covered |
|---|------|----------------|
| 1 | [1_concepts_base_file.sql](./LS_02/1_concepts_base_file.sql) | Seed script creating and populating the `products` table |
| 2 | [2_insert_single _row.sql](./LS_02/2_insert_single%20_row.sql) | Inserting a single row |
| 3 | [3_insert_multiple row.sql](./LS_02/3_insert_multiple%20row.sql) | Inserting multiple rows in a single `INSERT` statement |
| 4 | [4_select-specific-column_vs_select-star.sql](./LS_02/4_select-specific-column_vs_select-star.sql) | Selecting specific columns vs. `SELECT *` |
| 5 | [5_WHERE_basic_filter.sql](./LS_02/5_WHERE_basic_filter.sql) | Basic row filtering with `WHERE` |
| 6 | [6_AND_OR_NOT_filters.sql](./LS_02/6_AND_OR_NOT_filters.sql) | Combining conditions with `AND`, `OR`, and `NOT` |
| 7 | [7_like_ilike_patterns.sql](./LS_02/7_like_ilike_patterns.sql) | Case-sensitive (`LIKE`) and case-insensitive (`ILIKE`) pattern matching |
| 8 | [8_IN_NOT_IN_BETWEEN.sql](./LS_02/8_IN_NOT_IN_BETWEEN.sql) | Set membership and range filtering (`IN`, `NOT IN`, `BETWEEN`) |
| 9 | [9_NULL_AND_IS_NOT_NULL.sql](./LS_02/9_NULL_AND_IS_NOT_NULL.sql) | Checking missing values with `IS NULL` and `IS NOT NULL` |
| 10 | [10_ORDER_BY.sql](./LS_02/10_ORDER_BY.sql) | Sorting results with `ORDER BY` (`ASC`, `DESC`, multi-column) |
| 11 | [11_LIMIT_OFFSET_PAGINTION](./LS_02/11_LIMIT_OFFSET_PAGINTION) | Pagination using `LIMIT` and `OFFSET` |
| 12 | [12_UPDATE_SINGLE_ROW.sql](./LS_02/12_UPDATE_SINGLE_ROW.sql) | Updating a single row targeted by a unique column (`sku`) |
| 13 | [13_UPDATE_MULTIPLE_ROW.sql](./LS_02/13_UPDATE_MULTIPLE_ROW.sql) | Bulk updating multiple rows matching a condition |
| 14 | [14_DELETE ROW.SQL](./LS_02/14_DELETE%20ROW.SQL) | Removing rows with `DELETE FROM ... WHERE` |
| 15 | [15_returning_after_insert.sql](./LS_02/15_returning_after_insert.sql) | Using `RETURNING` after `INSERT`, `UPDATE`, and `DELETE` |

---

### `LS_03` — Relationships, Joins, Aggregations, Indexes & Transactions

Uses a relational blog schema (`users`, `posts`, `comments`, `tags`, `post_tags`) to practice relational modeling, joins, analytics, performance, and transaction safety.

| # | File | Topics Covered |
|---|------|----------------|
| 1 | [1_reset_and_seed_relationshipe.sql](./LS_03/1_reset_and_seed_relationshipe.sql) | Resetting and seeding `users`, `posts`, `comments`, `tags`, and `post_tags` |
| 2 | [2_foreign_key.sql](./LS_03/2_foreign_key.sql) | Foreign key references between parent and child tables |
| 3 | [3_one_to_many_relationshipe.sql](./LS_03/3_one_to_many_relationshipe.sql) | One-to-many relationships (`users` → `posts`) |
| 4 | [4_inner_join.sql](./LS_03/4_inner_join.sql) | `INNER JOIN` to retrieve matching rows across tables |
| 5 | [5_left_join.sql](./LS_03/5_left_join.sql) | `LEFT JOIN` to keep unmatched rows from the left table (`posts` → `comments`) |
| 6 | [6_many_to_many_relationshipe.sql](./LS_03/6_many_to_many_relationshipe.sql) | Many-to-many relationships via junction table (`posts` ↔ `post_tags` ↔ `tags`) |
| 7 | [7_table_aliases.sql](./LS_03/7_table_aliases.sql) | Using table and column aliases for readable multi-table queries |
| 8 | [8_aggregate_function.sql](./LS_03/8_aggregate_function.sql) | Aggregates: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `STRING_AGG`, `ARRAY_AGG`, `BOOL_AND`, `BOOL_OR`, `JSONB_AGG` |
| 9 | [9_group_by.sql](./LS_03/9_group_by.sql) | Grouping rows with `GROUP BY` and filtering groups with `HAVING` |
| 10 | [10_count_distinct.sql](./LS_03/10_count_distinct.sql) | Counting unique related records with `COUNT(DISTINCT ...)` |
| 11 | [11_sub_queries.sql](./LS_03/11_sub_queries.sql) | Scalar subqueries (e.g., filtering posts above average views) |
| 12 | [12_indexes.sql](./LS_03/12_indexes.sql) | Single-column and composite indexes (`CREATE INDEX IF NOT EXISTS`) |
| 13 | [13_transactions.sql](./LS_03/13_transactions.sql) | Transactions with `BEGIN`, `SAVEPOINT`, `ROLLBACK TO SAVEPOINT`, and `COMMIT` |

---

## Useful `psql` Meta-Commands

| Command | Description |
|---------|-------------|
| `\l` | List all databases on the server |
| `\c db_name` | Connect to a database (e.g., `\c first_db`) |
| `\dn` | List all schemas in the current database |
| `\dt` | List tables in the current `search_path` |
| `\dt *.*` | List tables across all schemas (`\dt basics.*` for the `basics` schema) |
| `\d table_name` | Inspect columns, data types, defaults, indexes, and constraints |
| `\dx` | List installed extensions in the current database |
