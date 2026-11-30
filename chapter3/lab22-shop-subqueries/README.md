# E-commerce — Nested Questions

IN, NOT IN, scalar and correlated subqueries on the store database.

**Dataset:** `chapter3/datasets/shop/`

| Table | Columns |
|---|---|
| `customer` | customer_id, name, city, email, joined_on |
| `product` | product_id, name, category, price, stock |
| `orders` | order_id, customer_id, order_date, status |
| `order_item` | order_id, product_id, quantity, unit_price |
| `review` | review_id, customer_id, product_id, rating, comment, reviewed_on |

**Lab schema:** `drill22` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.8.

## Workflow

```bash
cd chapter3/lab22-shop-subqueries
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List products more expensive than the average product price.
   Columns: name | price. Order by price descending, then name ascending.
2. List customers who have never placed an order.
   Columns: name. Order by name ascending.
3. List distinct customers who bought a product in the 'Books' category.
   Columns: name. Order by name ascending.
4. Find the customer(s) who placed the most orders.
   Columns: name. Order by name ascending.
5. List products that have never been ordered.
   Columns: name. Order by name ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
