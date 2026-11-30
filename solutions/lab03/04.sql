SELECT c.name, o.order_id
FROM customer c, orders o
WHERE c.customer_id = o.customer_id
  AND o.status = 'delivered'
ORDER BY o.order_id;
