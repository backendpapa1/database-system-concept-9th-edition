# E-commerce — Who Bought and Reviewed What

Multi-table work across customers, orders, order lines, products, and reviews.

**Dataset:** `chapter3/datasets/shop/`

| Table | Columns |
|---|---|
| `customer` | customer_id, name, city, email, joined_on |
| `product` | product_id, name, category, price, stock |
| `orders` | order_id, customer_id, order_date, status |
| `order_item` | order_id, product_id, quantity, unit_price |
| `review` | review_id, customer_id, product_id, rating, comment, reviewed_on |

**Lab schema:** `drill19` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.2, 3.4.1.

## Workflow

```bash
cd chapter3/lab19-shop-joins
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List every order line with the customer name and product name.
   Columns: order_id | customer name | product name | quantity. Order by order_id, then product name.
2. List products that have at least one review, with the review id.
   Columns: product name | review_id. Order by product name, then review_id.
3. List every review with the customer name, product name, and rating.
   Columns: customer name | product name | rating. Order by customer name, then product name.
4. List orders that contain a product from the 'Books' category.
   Columns: order_id | customer name | order_date. Order by order_id ascending.
5. List pairs of customers who live in the same city, once per pair (lower customer_id first).
   Columns: city | customer1 | customer2. Order by city, then customer1, then customer2.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
