SELECT DISTINCT c.name FROM customer c, account a, branch b WHERE c.customer_id = a.customer_id AND a.branch_id = b.branch_id AND b.city <> c.city ORDER BY c.name;
