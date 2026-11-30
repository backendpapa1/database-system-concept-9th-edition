SELECT c.name, p.name, oi.quantity, o.order_date
FROM customer c, orders o, order_item oi, product p
WHERE c.customer_id = o.customer_id
  AND oi.order_id = o.order_id
  AND p.product_id = oi.product_id
ORDER BY o.order_date, c.name, p.name;
