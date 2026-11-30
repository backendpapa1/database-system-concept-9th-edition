SELECT p.name, sum(oi.quantity) AS total_qty FROM product p, order_item oi WHERE p.product_id = oi.product_id GROUP BY p.name ORDER BY total_qty DESC, p.name;
