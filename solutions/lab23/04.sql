SELECT order_id, count(*) AS n FROM order_item GROUP BY order_id HAVING count(*) > 1 ORDER BY order_id;
