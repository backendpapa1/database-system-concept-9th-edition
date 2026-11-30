SELECT customer_id FROM customer EXCEPT SELECT customer_id FROM orders ORDER BY customer_id;
