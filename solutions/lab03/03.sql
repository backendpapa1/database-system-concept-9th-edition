SELECT oi.order_id, p.name, oi.quantity
FROM order_item oi, product p
WHERE oi.product_id = p.product_id
ORDER BY oi.order_id, p.name;
