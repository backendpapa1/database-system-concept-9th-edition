SELECT name FROM customer WHERE customer_id NOT IN (SELECT customer_id FROM orders) ORDER BY name;
