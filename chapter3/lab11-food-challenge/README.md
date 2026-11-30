# Food Delivery — Operations Review

A mixed set: joins, aggregation, a correlated condition, and per-group counts.

**Dataset:** `chapter3/datasets/food_delivery/`

| Table | Columns |
|---|---|
| `restaurant` | restaurant_id, name, city, rating, opened_on |
| `menu_item` | item_id, restaurant_id, name, price, category, is_available |
| `customer` | customer_id, name, email, phone, city, signup_date, loyalty_points |
| `orders` | order_id, customer_id, restaurant_id, order_time, status, total_amount |
| `order_item` | order_id, item_id, quantity, unit_price |
| `courier` | courier_id, name, phone, vehicle_type, hired_on |
| `delivery` | delivery_id, order_id, courier_id, picked_up_at, delivered_at |

**Lab schema:** `drill11` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.2, 3.7, 3.8.

## Workflow

```bash
cd chapter3/lab11-food-challenge
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. For each restaurant, show revenue from delivered orders.
   Columns: restaurant name | revenue. Order by revenue descending, then name ascending.
2. List distinct customers who have ordered from a restaurant in a different city from their own.
   Columns: name. Order by name ascending.
3. Among restaurants with at least 2 orders, find the one(s) with the highest rating.
   Columns: name | rating. Order by name ascending.
4. For each order, show the number of distinct items and the total quantity.
   Columns: order_id | item_count | total_qty. Order by order_id ascending.
5. For each courier, show the total number of deliveries and the number completed (delivered_at is not null).
   Columns: courier name | total | completed. Order by name ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
