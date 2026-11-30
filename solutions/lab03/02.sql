SELECT p.name, oi.quantity
FROM orders o, order_item oi, product p
WHERE o.order_id = 1002
  AND oi.order_id = o.order_id
  AND oi.product_id = p.product_id
ORDER BY p.name;
