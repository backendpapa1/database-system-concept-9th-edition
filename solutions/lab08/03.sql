SELECT c.name, sum(o.total_amount) AS total FROM customer c, orders o WHERE c.customer_id = o.customer_id GROUP BY c.name ORDER BY total DESC, c.name;
