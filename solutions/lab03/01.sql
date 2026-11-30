SELECT o.order_id, c.name, o.order_date
FROM orders o, customer c
WHERE o.customer_id = c.customer_id
ORDER BY o.order_id;
