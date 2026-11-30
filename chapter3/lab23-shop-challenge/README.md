# E-commerce — Store Review

A mixed set: revenue per customer, category volume, unreviewed purchases, and rating filters.

**Dataset:** `chapter3/datasets/shop/`

| Table | Columns |
|---|---|
| `customer` | customer_id, name, city, email, joined_on |
| `product` | product_id, name, category, price, stock |
| `orders` | order_id, customer_id, order_date, status |
| `order_item` | order_id, product_id, quantity, unit_price |
| `review` | review_id, customer_id, product_id, rating, comment, reviewed_on |

**Lab schema:** `drill23` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.2, 3.7, 3.8.

## Workflow

```bash
cd chapter3/lab23-shop-challenge
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. Show revenue per customer (sum of quantity * unit_price).
   Columns: customer name | revenue. Order by revenue descending, then name ascending.
2. Show the total quantity sold per category.
   Columns: category | total_qty. Order by total_qty descending, then category ascending.
3. List customers who bought a product but never reviewed it.
   Columns: customer name | product name. Order by customer name, then product name.
4. List orders with more than one product.
   Columns: order_id | n. Order by order_id ascending.
5. List products whose average rating is above 4.
   Columns: product name | avg_rating. Order by product name ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
