# Food Delivery — Cities, Unions, and NULLs

Set operations over restaurant and customer cities, plus a NULL check. Notice how UNION removes duplicates and UNION ALL does not.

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

**Lab schema:** `drill09` (created and loaded by `./setup/install.sh`).

**Book sections:** 3.5, 3.6.

## Workflow

```bash
cd chapter3/lab09-food-sets-nulls
./shell.sh
# fill in tasks/01.sql ... tasks/05.sql
./check.sh
```

## Tasks

1. List cities that appear in both restaurant and customer.
   Columns: city. Order by city ascending.
2. List cities that have a customer but no restaurant.
   Columns: city. Order by city ascending.
3. List every city from restaurant or customer, once each.
   Columns: city. Order by city ascending.
4. List every city value from restaurant and from customer, keeping duplicates.
   Columns: city. Order by city ascending.
5. List customers with no phone number.
   Columns: name | city. Order by name ascending.

One query per task file. Every multi-row task must end with `ORDER BY`;
the checker compares rows in order.
