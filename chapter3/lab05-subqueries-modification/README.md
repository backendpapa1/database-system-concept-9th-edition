# Lab 05 — Airline Bookings: Nested Queries and Changing Data

You are building the reporting and operations layer for an airline. The first
half of the lab is read-only: answer questions that require a query *inside* a
query. The second half changes the data — a new passenger, a new booking, a
price increase, check-ins, and cancellations.

**Book sections:** 3.8 (nested subqueries), 3.9 (modification of the database).

## Schema

| Table | Columns |
|---|---|
| `airport` | `code`, `name`, `city`, `country` |
| `flight` | `flight_id`, `flight_no`, `origin`, `destination`, `departs_at`, `arrives_at`, `aircraft`, `base_price` |
| `passenger` | `passenger_id`, `name`, `email`, `phone`, `country` |
| `booking` | `booking_id`, `passenger_id`, `flight_id`, `booked_at`, `seat`, `fare`, `status` |
| `payment` | `payment_id`, `booking_id`, `amount`, `method`, `paid_at` |

`payment.booking_id` is a plain foreign key, so PostgreSQL rejects deleting a
booking while a payment still points at it. `booking.passenger_id` works the
same way: deleting a passenger who still has a booking is rejected. You have to
delete the child rows first.

## Workflow

```bash
cd chapter3/lab05-subqueries-modification
./shell.sh
# part 1: fill in tasks/query/01.sql ... 11.sql
# part 2: fill in tasks/modify/12.sql ... 17.sql
./check.sh
```

The checker grades the read-only queries first. Then it **resets the data** to
its original state, runs your six modification files in order, and checks the
final database. After it finishes it restores the starting data again, so you
can run `./check.sh` as many times as you like; modifications never leak into
the next run.

## Part 1 — nested queries

| # | Skill |
|---|---|
| 01 | `IN` with a subquery |
| 02 | `NOT IN` with a subquery |
| 03 | `EXISTS` |
| 04 | `NOT EXISTS` |
| 05 | `> ANY` |
| 06 | `> ALL` |
| 07 | correlated subquery |
| 08 | subquery in `FROM` |
| 09 | `WITH` |
| 10 | scalar subquery in `SELECT` |
| 11 | `NOT EXISTS` with a condition |

A few things to notice:

- `IN` and `EXISTS` often answer the same question. `EXISTS` stops at the first
  match and handles correlated conditions more naturally.
- `> ANY (subquery)` means "greater than at least one value"; `> ALL` means
  "greater than every value". Tasks 05 and 06 use the same subquery and produce
  very different row counts.
- A correlated subquery references the outer row (`f.origin` in task 07). It is
  re-evaluated conceptually for each outer row.
- A subquery in `FROM` must have an alias (task 08's `departures`).
- A scalar subquery returns exactly one value and can sit anywhere an expression
  can (task 10).

## Part 2 — changing data

| # | Operation |
|---|---|
| 12 | `INSERT` a passenger |
| 13 | `INSERT` a booking, with the fare taken from a scalar subquery |
| 14 | `UPDATE` all LOS departure prices by 10% |
| 15 | `UPDATE` booking statuses using a subquery on `flight` |
| 16 | `DELETE` passengers with no bookings |
| 17 | delete cancelled payments first, then the cancelled bookings |

Notes:

- Task 13 must read `base_price` *before* task 14 raises it. The order matters;
  the files run 12 → 17.
- Task 16 runs before task 17 on purpose. At that moment Tunde still has a
  (cancelled) booking, so he is not deleted. After task 17 removes the cancelled
  booking, he remains in the table with no bookings. That is the expected final
  state.
- Task 17 has two `DELETE`s for a reason. If you delete a booking while its
  payment still exists, the foreign key rejects the delete. Delete the payments
  first, then the bookings. This is the same rule as exercise 3.12(e).
- The checker also verifies that deleting a passenger who still has a booking is
  rejected by the foreign key.
