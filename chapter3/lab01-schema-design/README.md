# Lab 01 — Design a Food-Delivery Database

You are the first engineer at a food-delivery startup. Before anyone writes a
single line of application code, the database needs a schema: the tables, the
columns, the types, the primary keys, the foreign keys, and the `NOT NULL`
constraints.

This lab is **from scratch**. The `lab01_delivery` schema starts empty. You
write the `CREATE TABLE` statements, and the checker tells you whether the
database behaves the way §3.2.2 says it should.

**Book section:** 3.2 (SQL Data Definition). The lab uses only what §3.2.2
teaches: `CREATE TABLE`, the basic types, `PRIMARY KEY`, `FOREIGN KEY`,
`NOT NULL`, `DROP TABLE`, and `ALTER TABLE ADD` / `DROP`.

## The schema you must build

| Table | Columns |
|---|---|
| `restaurant` | `restaurant_id INT` PK, `name VARCHAR(60) NOT NULL`, `city VARCHAR(40) NOT NULL`, `rating NUMERIC(2,1)`, `opened_on DATE` |
| `menu_item` | `item_id INT` PK, `restaurant_id INT NOT NULL` FK → `restaurant`, `name VARCHAR(60) NOT NULL`, `price NUMERIC(8,2) NOT NULL`, `category VARCHAR(30) NOT NULL`, `is_available BOOLEAN` |
| `customer` | `customer_id INT` PK, `name VARCHAR(60) NOT NULL`, `email VARCHAR(80) NOT NULL`, `phone VARCHAR(20)`, `city VARCHAR(40) NOT NULL`, `signup_date DATE NOT NULL` |
| `orders` | `order_id INT` PK, `customer_id INT NOT NULL` FK → `customer`, `restaurant_id INT NOT NULL` FK → `restaurant`, `order_time TIMESTAMP NOT NULL`, `status VARCHAR(20) NOT NULL`, `total_amount NUMERIC(10,2) NOT NULL` |
| `order_item` | `order_id INT NOT NULL` FK → `orders`, `item_id INT NOT NULL` FK → `menu_item`, `quantity INT NOT NULL`, `unit_price NUMERIC(8,2) NOT NULL`, PK `(order_id, item_id)` |
| `courier` | `courier_id INT` PK, `name VARCHAR(60) NOT NULL`, `phone VARCHAR(20) NOT NULL`, `vehicle_type VARCHAR(20) NOT NULL`, `hired_on DATE NOT NULL` |
| `delivery` | `delivery_id INT` PK, `order_id INT NOT NULL` FK → `orders`, `courier_id INT NOT NULL` FK → `courier`, `picked_up_at TIMESTAMP`, `delivered_at TIMESTAMP` |

Then, after the seven tables:

- **Task 08** adds `customer.loyalty_points INT` (existing rows get NULL).
- **Task 09** creates and then drops a scratch table.
- **Task 10** adds a `nickname` column to `customer` and drops it again.

## Workflow

```bash
./setup/install.sh      # once, from the repo root
cd chapter3/lab01-schema-design
./shell.sh              # optional: poke at the database by hand
# fill in tasks/01.sql ... tasks/10.sql
./check.sh
```

The tasks must be done in order: `menu_item` references `restaurant`, and so on.

## How grading works

1. The checker drops and recreates `lab01_delivery`.
2. It runs `tasks/*.sql` in filename order.
3. It loads `data/seed.sql`. **If this fails, a column name, type, or
   constraint is wrong** — the error names the problem.
4. It runs `check/verify.sql`, which checks:
   - every table and the required columns exist,
   - the composite primary key on `order_item` is right,
   - the foreign keys point at the right parents,
   - bad inserts are rejected with the *right* SQLSTATE (FK and `NOT NULL`),
   - deleting a parent row that still has children is rejected.

You want every line to say `PASS`.

## Notes worth internalising

- `PRIMARY KEY` already means `NOT NULL` and unique; you do not need to
  repeat them.
- A foreign key must reference a primary-key or unique column.
- A plain foreign key stops you deleting a parent row while children still
  reference it. The checker tests this with a restaurant that still has menu
  items and orders.
- `ALTER TABLE ... ADD A D` assigns NULL to existing rows. There is no
  `DEFAULT` in §3.2.2.
- `DELETE FROM t` empties a table but keeps it. `DROP TABLE t` removes the
  table itself. Task 09 is about the difference.

## Scope note

`CHECK`, `UNIQUE`, `DEFAULT`, and `ON DELETE CASCADE` are introduced in §4.4,
so this lab does not require them. If you add them anyway they are harmless,
but the checker will not test them.
