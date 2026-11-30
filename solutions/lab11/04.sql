SELECT order_id, count(DISTINCT item_id) AS item_count, sum(quantity) AS total_qty FROM order_item GROUP BY order_id ORDER BY order_id;
