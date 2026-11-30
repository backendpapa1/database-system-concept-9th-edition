# Food Delivery — Totals and Averages

Counts, sums, averages, GROUP BY and HAVING on the food-delivery database.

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

**Lab schema:** `drill08` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.7.

## Workflow

```bash
cd chapter3/lab08-food-aggregates
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. Count the menu items for each restaurant.
   Columns: restaurant_id | n. Order by restaurant_id ascending.
2. Show the average menu price per category, rounded to 2 decimals.
   Columns: category | avg_price. Order by category ascending.
3. Show the total order amount per customer, using the customer name.
   Columns: name | total. Order by total descending, then name ascending.
4. List restaurants that have more than 2 menu items.
   Columns: restaurant name | n. Order by n descending, then name ascending.
5. Show the total quantity sold for each menu item that has been sold.
   Columns: item name | total_qty. Order by total_qty descending, then item name ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
