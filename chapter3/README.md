# Chapter 3 — Introduction to SQL

Five core labs plus thirty drills, 216 checked tasks in all. The core labs each
introduce a different real-world company; the drills reuse those five datasets
so you can practise the same idea on a different schema.

## Core labs (01-05)

| Lab | Company | You practise | Book sections |
|---|---|---|---|
| [01 — Schema Design](lab01-schema-design/README.md) | Food delivery startup | `CREATE TABLE`, types, primary keys, foreign keys, `NOT NULL`, `ALTER`, `DROP` | 3.2 |
| [02 — Single-Table](lab02-single-table/README.md) | Music streaming service | `SELECT`, `WHERE`, `DISTINCT`, `LIKE`, `BETWEEN`, arithmetic, aliases, multi-key `ORDER BY`, NULL checks | 3.3.1, 3.4, 3.6 |
| [03 — Joins](lab03-joins/README.md) | E-commerce order desk | multi-table queries, aliases, self-joins, diagnosing a Cartesian product | 3.3.2, 3.4.1 |
| [04 — Sets, NULLs, Aggregates](lab04-sets-null-aggregates/README.md) | Neo-bank | `UNION` / `INTERSECT` / `EXCEPT`, `GROUP BY`, `HAVING`, `COUNT` / `SUM` / `AVG`, NULL logic, `COUNT(*)` vs `COUNT(column)` | 3.5, 3.6, 3.7 |
| [05 — Subqueries & Modification](lab05-subqueries-modification/README.md) | Airline | `IN`, `EXISTS`, `ANY` / `ALL`, correlated subqueries, `WITH`, scalar subqueries, `INSERT` / `UPDATE` / `DELETE` | 3.8, 3.9 |

## Drill set (06-35)

Thirty short labs, five tasks each. Each row is a dataset; each column is a
topic. Pick a row and go left to right, or jump to the topic you want to
practise.

| Dataset | Select | Joins | Aggregates | Sets / NULLs | Subqueries | Challenge |
|---|---|---|---|---|---|---|
| **Food delivery** | [06](lab06-food-select/README.md) | [07](lab07-food-joins/README.md) | [08](lab08-food-aggregates/README.md) | [09](lab09-food-sets-nulls/README.md) | [10](lab10-food-subqueries/README.md) | [11](lab11-food-challenge/README.md) |
| **Music streaming** | [12](lab12-music-select/README.md) | [13](lab13-music-joins/README.md) | [14](lab14-music-aggregates/README.md) | [15](lab15-music-sets-nulls/README.md) | [16](lab16-music-subqueries/README.md) | [17](lab17-music-challenge/README.md) |
| **E-commerce** | [18](lab18-shop-select/README.md) | [19](lab19-shop-joins/README.md) | [20](lab20-shop-aggregates/README.md) | [21](lab21-shop-sets-nulls/README.md) | [22](lab22-shop-subqueries/README.md) | [23](lab23-shop-challenge/README.md) |
| **Neo-bank** | [24](lab24-bank-select/README.md) | [25](lab25-bank-joins/README.md) | [26](lab26-bank-aggregates/README.md) | [27](lab27-bank-sets-nulls/README.md) | [28](lab28-bank-subqueries/README.md) | [29](lab29-bank-challenge/README.md) |
| **Airline** | [30](lab30-airline-select/README.md) | [31](lab31-airline-joins/README.md) | [32](lab32-airline-aggregates/README.md) | [33](lab33-airline-sets-nulls/README.md) | [34](lab34-airline-subqueries/README.md) | [35](lab35-airline-challenge/README.md) |

Each drill has its own schema (`drill06` ... `drill35`) loaded from
`chapter3/datasets/`. They are read-only and independent, so any order works.
The **Challenge** column assumes the whole chapter (through §3.9); the other
columns assume only the topic named plus earlier sections.

## Suggested pace

- **Lab 01** is the foundation. Do it first; it makes the later labs' tables
  feel familiar.
- **Labs 02-04** are independent and can be done in any order, though 02 → 03 →
  04 is the gentlest slope.
- **Lab 05** is the hardest. It combines everything and adds data modification.
- **Drills 06-35** are short practice sets. After the core labs, do a row at a
  time; after a weak spot, jump straight to that column.

## A note on the book's join syntax

Chapter 3 writes joins like this:

```sql
select name, course_id
from instructor, teaches
where instructor.ID = teaches.ID;
```

That is the style used in the lab tasks. `JOIN ... ON` and `NATURAL JOIN` are
equivalent and standard, but the book introduces them in chapter 4. You may use
either style in your answers; the checker only looks at the result.

## What the checker actually does

- **query labs** (02, 03, 04 and all thirty drills): runs each `tasks/NN.sql`
  in a transaction, compares the rows with `expected/NN.out`, then rolls back.
- **ddl lab** (01): drops and recreates your schema, runs your `tasks/*.sql` in
  order, loads the seed file, then runs `check/verify.sql`.
- **hybrid lab** (05): grades the read-only queries first, then resets the data,
  runs your modification files, and checks the final state.

`./tools/selftest.sh` runs the checker against every reference solution and
should end with `labs passed: 35, failed: 0`.

## Scope note

The tasks stick to the sections listed for each lab. Two things are deliberately
not required:

- **`CHECK`, `UNIQUE`, `DEFAULT`, `ON DELETE CASCADE`** are introduced in §4.4,
  so no task asks you to write or reason about them. The provided dataset
  schemas use a few of them internally to protect the seed data; that does not
  affect the answers.
- **`JOIN ... ON`, outer joins, views, and transactions** are chapter 4+, so
  they are not used. All joins are written the chapter-3 way: tables in `FROM`,
  match condition in `WHERE`.

If you see one of these in a dataset schema but not in a task, that is why.
