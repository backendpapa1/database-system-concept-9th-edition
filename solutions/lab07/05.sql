SELECT DISTINCT c.name FROM orders o, customer c, restaurant r WHERE o.customer_id = c.customer_id AND o.restaurant_id = r.restaurant_id AND r.name = 'Spice Route' ORDER BY c.name;
