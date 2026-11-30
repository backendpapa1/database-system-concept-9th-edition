SELECT DISTINCT p.name
FROM product p, order_item oi, orders o
WHERE p.product_id = oi.product_id
  AND oi.order_id = o.order_id
  AND o.status = 'delivered'
ORDER BY p.name;
