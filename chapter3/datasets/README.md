# Shared drill datasets

The thirty drills (labs 06-35) reuse five datasets. Each drill folder has a
`dataset` symlink to one of these directories, and `setup/install.sh` loads that
dataset into the drill's own schema (`drill06` ... `drill35`).

| Directory | Same schema as | Drill labs |
|---|---|---|
| `food_delivery/` | lab 01 (student-built) | 06-11 |
| `music/` | lab 02 | 12-17 |
| `shop/` | lab 03 | 18-23 |
| `bank/` | lab 04 | 24-29 |
| `airline/` | lab 05 | 30-35 |

The schemas match the core labs. The drill copies add a few rows to create the
edge cases the drills need:

- **food** — customers with no orders, a city with no restaurant, unsold items;
- **music** — a user who has never played anything;
- **shop** — a product nobody ordered, and a review with no comment;
- **bank** — an account held in a different city from the customer's home;
- **airline** — no extra rows needed.

Those rows are appended at the end of each `seed.sql` and marked with a
comment, so you can see exactly what was added.
