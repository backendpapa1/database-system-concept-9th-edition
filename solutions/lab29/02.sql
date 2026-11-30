SELECT c.name, sum(a.balance) AS total FROM customer c, account a WHERE c.customer_id = a.customer_id GROUP BY c.name HAVING sum(a.balance) > 500000 ORDER BY total DESC, c.name;
