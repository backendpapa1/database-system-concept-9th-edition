SELECT c.name, count(*) AS n FROM customer c, orders o WHERE c.customer_id = o.customer_id GROUP BY c.name HAVING count(*) > 1 ORDER BY n DESC, c.name;
