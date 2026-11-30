SELECT o.order_id, c.name, r.name FROM orders o, customer c, restaurant r WHERE o.customer_id = c.customer_id AND o.restaurant_id = r.restaurant_id ORDER BY o.order_id;
