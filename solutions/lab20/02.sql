SELECT p.category, sum(oi.quantity * oi.unit_price) AS revenue FROM product p, order_item oi WHERE p.product_id = oi.product_id GROUP BY p.category ORDER BY revenue DESC, p.category;
