SELECT c.name, count(*) AS n FROM customer c, orders o WHERE c.customer_id = o.customer_id GROUP BY c.name ORDER BY n DESC, c.name;
