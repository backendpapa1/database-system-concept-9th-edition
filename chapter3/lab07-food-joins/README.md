# Food Delivery — Who Ordered What

Multi-table questions on the food-delivery database: orders, customers, restaurants, items, and couriers.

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

**Lab schema:** `drill07` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.3.2, 3.4.1.

## Workflow

```bash
cd chapter3/lab07-food-joins
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List every order with the customer name and restaurant name.
   Columns: order_id | customer name | restaurant name. Order by order_id ascending.
2. List every menu item with its restaurant name and city.
   Columns: item name | restaurant name | city. Order by restaurant name, then item name.
3. List the items in order 1003 with their quantity.
   Columns: item name | quantity. Order by item name ascending.
4. List every delivery with the courier name and vehicle type.
   Columns: delivery_id | courier name | vehicle_type. Order by delivery_id ascending.
5. List the distinct names of customers who have ordered from 'Spice Route'.
   Columns: name. Order by name ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
