# DSC Learning Lab

Hands-on labs for *Database System Concepts* (Silberschatz, Korth & Sudarshan,
7th edition). Each chapter gets a set of labs. Each lab is a self-contained
real-world problem with its own dataset, numbered tasks, and an automatic
checker.

**Start here:** [chapter3/README.md](chapter3/README.md) — five core labs and
thirty drills on Introduction to SQL (216 checked tasks).

## Requirements

- PostgreSQL 16+ and `psql` (this machine has PostgreSQL 18.1).
- Nothing else. No Python, no Node. (Python 3 is only needed if you want to
  regenerate the drill labs; using them needs only `psql`.)

## First-time setup

```bash
./setup/install.sh
```

This creates the `dsc` database and loads every lab's dataset into its own
schema (`lab01_delivery`, `lab02_music`, and so on).

## Working a lab

```bash
cd chapter3/lab02-single-table
./shell.sh          # psql, with the lab schema already on the search_path
```

Open `tasks/01.sql`, read the comment, write your query underneath it, save.
Then, from the lab directory:

```bash
./check.sh
```

The checker runs each task inside a transaction, compares the result with
`expected/`, and rolls back. You get PASS/FAIL per task plus a diff showing
exactly what differed. Queries never modify the dataset.

To check only the task you just finished:

```bash
./check.sh 08
```

`SKIP` means the task file is still just the prompt comment -- not attempted
yet. A full `./check.sh` runs every task, so unfinished tasks show as `SKIP`
rather than as noisy failures.

Reset a lab's data at any time:

```bash
./setup/reset.sh chapter3/lab02-single-table
```

### Loading a lab into your own database

If you are not using the `dsc` schemas, load the schema file first and then the
seed:

```bash
psql -d yourdb -f chapter3/lab04-sets-null-aggregates/dataset/schema.sql
psql -d yourdb -f chapter3/lab04-sets-null-aggregates/dataset/seed.sql
```

Every `dataset/schema.sql` starts with `DROP TABLE IF EXISTS ... CASCADE` for
all lab table names, so loading a new lab clears the previous lab's tables.
Use a dedicated lab database or schema; do not point it at data you care about.

## Layout

```
chapter3/labNN-.../
  README.md         the scenario and what to practise
  lab.conf          schema name and checker mode
  dataset/          schema.sql + seed.sql (labs 02-05)
  data/seed.sql     seed loaded after your DDL (lab 01)
  tasks/            one file per task; this is where you write
  check/verify.sql  final-state assertions (labs 01 and 05)
  expected/         the expected result of every task
  check.sh          grade the lab
  shell.sh          open psql in the lab schema

chapter3/datasets/  shared dataset copies used by the drill labs
tools/check.sh      generic checker: query | ddl | hybrid
tools/psql-lab.sh   open psql with a lab's search_path
tools/selftest.sh   run the checker against every reference solution
tools/gen-expected.sh  regenerate expected/ from solutions/
tools/build_drills.py  generator for the drill labs (maintenance only)
tools/specs/        the 30 drill definitions
setup/install.sh    create dsc and load every lab
setup/reset.sh      reset one lab
solutions/          reference answers - try the lab yourself first
```

## Two rules that keep the checker honest

1. **One answer per task file.** Do not put several queries in one file.
2. **End every multi-row task with `ORDER BY`.** The checker compares rows in
   order. A correct set of rows in a different order still fails.

## Chapter 3 scope

The labs follow the 7th-edition chapter 3 ("Introduction to SQL", pp. 94-153):

- 3.2 SQL data definition
- 3.3 basic queries and multi-relation queries (comma-separated `FROM` + `WHERE`)
- 3.4 rename, strings, select-list expressions, ordering, predicates
- 3.5 set operations
- 3.6 null values
- 3.7 aggregate functions
- 3.8 nested subqueries
- 3.9 modification of the database

Outer joins, views, and transactions are introduced in later chapters and are
not used in these labs.

Labs 01-05 are the core sequence. Labs 06-35 are five-task drills: six per
dataset, covering select, joins, aggregates, sets/NULLs, subqueries, and a
mixed challenge. They share the five real-world datasets in
`chapter3/datasets/` and each runs in its own `drillNN` schema. The Challenge
drills assume the whole chapter; the other drills assume only their topic and
earlier sections.

The dataset schemas use a few §4.4 constraints internally (`CHECK`, `UNIQUE`,
`DEFAULT`) to protect the seed data. The tasks never ask you to write or reason
about them.

## PostgreSQL vs. the book

PostgreSQL is the closest freely available match to standard SQL, and the
book's Tools section recommends it. A few book constructs do not work here;
the labs point them out where relevant:

| Book / other systems | PostgreSQL |
|---|---|
| `x IS NOT 'value'` | `x <> 'value'` (or `x IS DISTINCT FROM 'value'`) |
| `WHERE ... UNIQUE (subquery)` | not implemented; use `NOT EXISTS` or `COUNT` |
| `MINUS` (Oracle) | `EXCEPT` |
| alias in `HAVING` | not allowed; repeat the aggregate expression |
| `CONCAT(a, b)` (MySQL) | `a \|\| b`, or `CONCAT` also works |

The bigger difference is behavioural: PostgreSQL **enforces** types and
constraints, which is exactly what makes lab 01 meaningful.
