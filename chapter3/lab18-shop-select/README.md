# E-commerce — Product Desk Basics

Single-table filters and ordering on the store database. One product in this copy has never been ordered.

**Dataset:** `chapter3/datasets/shop/`

| Table | Columns |
|---|---|
| `customer` | customer_id, name, city, email, joined_on |
| `product` | product_id, name, category, price, stock |
| `orders` | order_id, customer_id, order_date, status |
| `order_item` | order_id, product_id, quantity, unit_price |
| `review` | review_id, customer_id, product_id, rating, comment, reviewed_on |

**Lab schema:** `drill18` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.1, 3.4.

## Workflow

```bash
cd chapter3/lab18-shop-select
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List products priced above 20000.
   Columns: name | price. Order by price descending, then name ascending.
2. List each distinct product category once.
   Columns: category. Order by category ascending.
3. List customers who live in Lagos.
   Columns: name | city. Order by name ascending.
4. List orders placed in February 2024.
   Columns: order_id | order_date. Order by order_date ascending, then order_id ascending.
5. List reviews with a rating of 5.
   Columns: review_id | product_id. Order by review_id ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
