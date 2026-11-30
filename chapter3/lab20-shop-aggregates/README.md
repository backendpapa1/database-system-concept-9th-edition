# E-commerce — Sales Totals

Counts, sums, averages, GROUP BY and HAVING on the store database.

**Dataset:** `chapter3/datasets/shop/`

| Table | Columns |
|---|---|
| `customer` | customer_id, name, city, email, joined_on |
| `product` | product_id, name, category, price, stock |
| `orders` | order_id, customer_id, order_date, status |
| `order_item` | order_id, product_id, quantity, unit_price |
| `review` | review_id, customer_id, product_id, rating, comment, reviewed_on |

**Lab schema:** `drill20` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.7.

## Workflow

```bash
cd chapter3/lab20-shop-aggregates
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. Show the total quantity sold per product that has been sold.
   Columns: product name | total_qty. Order by total_qty descending, then name ascending.
2. Show revenue per category (sum of quantity * unit_price).
   Columns: category | revenue. Order by revenue descending, then category ascending.
3. Show the number of orders per customer.
   Columns: customer name | n. Order by n descending, then name ascending.
4. Show the average rating per product that has reviews, rounded to 2 decimals.
   Columns: product name | avg_rating. Order by product name ascending.
5. List customers with more than 1 order.
   Columns: customer name | n. Order by n descending, then name ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
