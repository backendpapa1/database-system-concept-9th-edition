# E-commerce — Customers, Sets, and NULLs

Set operations over customer ids and orders, plus a NULL check on reviews.

**Dataset:** `chapter3/datasets/shop/`

| Table | Columns |
|---|---|
| `customer` | customer_id, name, city, email, joined_on |
| `product` | product_id, name, category, price, stock |
| `orders` | order_id, customer_id, order_date, status |
| `order_item` | order_id, product_id, quantity, unit_price |
| `review` | review_id, customer_id, product_id, rating, comment, reviewed_on |

**Lab schema:** `drill21` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.5, 3.6.

## Workflow

```bash
cd chapter3/lab21-shop-sets-nulls
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List customer ids that have placed an order.
   Use INTERSECT.
   Columns: customer_id. Order by customer_id ascending.
2. List customer ids that have no order.
   Use EXCEPT.
   Columns: customer_id. Order by customer_id ascending.
3. List every customer id from customer or orders, once each.
   Columns: customer_id. Order by customer_id ascending.
4. List every customer_id value from customer and from orders, keeping duplicates.
   Columns: customer_id. Order by customer_id ascending.
5. List reviews that have no comment.
   Columns: review_id | customer_id. Order by review_id ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
