SELECT p.name, c.name
FROM customer c, orders o, order_item oi, product p
WHERE o.order_id = 1002
  AND oi.order_id = o.order_id
  AND p.product_id = oi.product_id
  AND c.customer_id = o.customer_id
ORDER BY p.name;
