SELECT c.name, c.city, o.order_date
FROM customer c, orders o
WHERE c.customer_id = o.customer_id
  AND o.status = 'delivered'
  AND o.order_date >= DATE '2024-01-01'
  AND o.order_date < DATE '2025-01-01'
ORDER BY o.order_date, c.name;
