SELECT customer_id FROM customer INTERSECT SELECT customer_id FROM orders ORDER BY customer_id;
