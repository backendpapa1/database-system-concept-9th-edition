# Lab 04 — Sets, NULLs, and Groups at a Neo-Bank

You are a data analyst at a digital bank. The risk team wants to know who has
an account, who has a loan, and who has both. The finance team wants totals and
averages per branch. And the customer table has a few missing phone numbers,
which is exactly where SQL's three-valued logic starts to bite.

**Book sections:** 3.5 (set operations), 3.6 (null values), 3.7 (aggregate
functions).

## Schema

| Table | Columns |
|---|---|
| `branch` | `branch_id`, `name`, `city` |
| `customer` | `customer_id`, `name`, `city`, `phone` |
| `account` | `account_id`, `customer_id`, `branch_id`, `account_type`, `balance`, `opened_on` |
| `txn` | `txn_id`, `account_id`, `txn_time`, `amount`, `kind` |
| `loan` | `loan_id`, `customer_id`, `branch_id`, `amount`, `status` |

Deliberate edge cases in the seed data:

- customers 2, 6 and 10 have a **NULL phone**;
- customer 9 has no account and no loan;
- customer 10 has a loan but no account;
- customer 4 has an account but no loan;
- branch 7 has no accounts and no loans.

## Workflow

```bash
cd chapter3/lab04-sets-null-aggregates
./shell.sh
# fill in tasks/01.sql ... tasks/15.sql
./check.sh
```

## Tasks at a glance

| # | Skill |
|---|---|
| 01 | `UNION` |
| 02 | `INTERSECT` |
| 03 | `EXCEPT` |
| 04 | `UNION` removes duplicates |
| 05 | `UNION ALL` keeps them |
| 06 | `IS NULL` |
| 07 | `COUNT(*)` vs `COUNT(column)` vs `COUNT(DISTINCT ...)` |
| 08 | `GROUP BY` + `AVG` |
| 09 | `HAVING` with an aggregate expression |
| 10 | `WHERE` before `GROUP BY` |
| 11 | `COUNT(DISTINCT ...)` |
| 12 | `AND`/`OR` with `IS NULL` / `IS NOT NULL` |
| 13 | `COUNT(*)` vs `COUNT(phone)` per group |
| 14 | join + aggregate |
| 15 | `every()` boolean aggregate |

## Notes

- `UNION` removes duplicate rows; `UNION ALL` does not. Tasks 04 and 05 are the
  same two tables, so you can see the row count jump.
- `INTERSECT` keeps rows in both inputs; `EXCEPT` keeps rows in the first input
  that are not in the second.
- `COUNT(*)` counts rows. `COUNT(phone)` counts only non-NULL phones.
  `AVG(balance)` ignores NULL balances (there are none here, but the rule
  matters).
- An output alias works in `ORDER BY` and in `GROUP BY`, but **not** in
  `HAVING`. In task 09 you must repeat `sum(amount)` in the `HAVING` clause.
- `WHERE` filters rows before grouping; `HAVING` filters groups after
  aggregation. Task 10 is `WHERE`; task 09 is `HAVING`.
- `every(condition)` is the boolean aggregate: it returns true only when the
  condition holds for every row in the group. `bool_and` is PostgreSQL's
  synonym; `bool_or` is its "at least one" counterpart.

## Tasks 12 and 13: NULL logic and counting

Task 12 combines `AND`/`OR` with `IS NULL` / `IS NOT NULL`. Remember the
three-valued logic from 3.6: a comparison with NULL is *unknown*, and a row is
kept only when the whole predicate is *true*. Parentheses make the two groups
unambiguous.

Task 13 shows the difference between `COUNT(*)` and `COUNT(phone)`.
`COUNT(*)` counts rows; `COUNT(phone)` counts only the non-NULL phones. Kano
still appears with `total = 1` and `with_phone = 0`.
