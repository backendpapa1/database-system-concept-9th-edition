SELECT p.category, sum(oi.quantity) AS total_qty FROM product p, order_item oi WHERE p.product_id = oi.product_id GROUP BY p.category ORDER BY total_qty DESC, p.category;
