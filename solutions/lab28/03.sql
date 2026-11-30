SELECT DISTINCT c.name FROM customer c, loan l WHERE c.customer_id = l.customer_id AND l.amount > (SELECT avg(amount) FROM loan) ORDER BY c.name;
