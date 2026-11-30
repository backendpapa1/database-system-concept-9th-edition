# Food Delivery — Reading the Menu

Warm up on the food-delivery database: projection, filters, DISTINCT, NULL checks, and ordering. Every answer comes from a single table.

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

**Lab schema:** `drill06` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.1, 3.4, 3.6.

## Workflow

```bash
cd chapter3/lab06-food-select
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List restaurants in Lagos with a rating of at least 4.0.
   Columns: name | rating. Order by rating descending, then name ascending.
2. List available menu items priced below 3000.
   Columns: name | price. Order by price ascending, then name ascending.
3. List each distinct menu category once.
   Columns: category. Order by category ascending.
4. List customers who have no phone number.
   Columns: name | city. Order by name ascending.
5. List orders whose total_amount is between 5000 and 9000 inclusive.
   Columns: order_id | total_amount. Order by total_amount descending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
