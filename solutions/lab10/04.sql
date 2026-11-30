SELECT name FROM customer WHERE customer_id IN (SELECT o.customer_id FROM orders o, restaurant r WHERE o.restaurant_id = r.restaurant_id AND r.city = 'Abuja') ORDER BY name;
