# Food Delivery — Questions Inside Questions

IN, NOT IN, scalar subqueries, and one correlated subquery on the food-delivery database.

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

**Lab schema:** `drill10` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.8.

## Workflow

```bash
cd chapter3/lab10-food-subqueries
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List restaurants that have at least one menu item priced above 6000.
   Columns: name. Order by name ascending.
2. List customers who have never placed an order.
   Columns: name. Order by name ascending.
3. List menu items priced above the average menu price.
   Columns: name | price. Order by price descending, then name ascending.
4. List the distinct names of customers who have ordered from a restaurant in Abuja.
   Columns: name. Order by name ascending.
5. For each category, list the most expensive menu item.
   Columns: category | name | price. Order by category ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
