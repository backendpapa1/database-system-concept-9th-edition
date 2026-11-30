SELECT DISTINCT c.name FROM customer c, orders o, restaurant r WHERE c.customer_id = o.customer_id AND o.restaurant_id = r.restaurant_id AND r.city <> c.city ORDER BY c.name;
