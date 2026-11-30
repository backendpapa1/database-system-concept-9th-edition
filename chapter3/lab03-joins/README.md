# Lab 03 — E-commerce Order Desk

You are working the data desk at an online store. Customer service wants to see
orders next to the people who placed them, the products inside them, and the
reviews they left. Almost every useful question now spans more than one table.

**Book sections:** 3.3.2 (queries on multiple relations), 3.4.1 (the rename
operation / table aliases).

## Schema

| Table | Columns |
|---|---|
| `customer` | `customer_id`, `name`, `city`, `email`, `joined_on` |
| `product` | `product_id`, `name`, `category`, `price`, `stock` |
| `orders` | `order_id`, `customer_id`, `order_date`, `status` |
| `order_item` | `order_id`, `product_id`, `quantity`, `unit_price`, PK `(order_id, product_id)` |
| `review` | `review_id`, `customer_id`, `product_id`, `rating`, `comment`, `reviewed_on` |

There are two customers named **Ada Obi**, in different cities. That is not a
mistake; it is there so that you cannot rely on names being unique.

## Workflow

```bash
cd chapter3/lab03-joins
./shell.sh
# fill in tasks/01.sql ... tasks/10.sql
./check.sh
```

## The style used in this chapter

Chapter 3 joins tables by listing them in `FROM` and putting the match
condition in `WHERE`:

```sql
SELECT o.order_id, c.name
FROM orders o, customer c
WHERE o.customer_id = c.customer_id;
```

Aliases (`o`, `c`) are not decoration. Once two tables share a column name, the
alias is how you say which one you mean, and a self-join is impossible without
two aliases for the same table.

## Tasks at a glance

| # | Skill |
|---|---|
| 01 | two-table join |
| 02 | join + filter on one order |
| 03 | three-table join |
| 04 | aliases |
| 05 | join + two filters |
| 06 | self-join (pairs in the same city) |
| 07 | self-join against one specific row |
| 08 | join + `DISTINCT` |
| 09 | debug a missing join condition |
| 10 | four-table join |

## Task 09: the Cartesian product

The README in `tasks/09.sql` gives you a broken query:

```sql
SELECT p.name, c.name
FROM customer c, product p, order_item oi
WHERE oi.order_id = 1002;
```

With 8 customers, 10 products, and one matching order line, this returns
8 × 10 × 1 = **80 rows**. The `FROM` clause alone produces a Cartesian product;
the `WHERE` clause is supposed to cut it down to the rows that actually belong
together. This query only filters the order, so every customer is paired with
every product.

Your job is to add the missing match conditions. The correct answer has **one**
row: order 1002 contains the Wireless Earbuds, and it belongs to Tunde Bello.

This is the single most common multi-table bug. The database will happily
return millions of meaningless rows; it never guesses what you meant.
