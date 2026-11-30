SELECT order_id, order_date FROM orders WHERE order_date >= DATE '2024-02-01' AND order_date < DATE '2024-03-01' ORDER BY order_date, order_id;
