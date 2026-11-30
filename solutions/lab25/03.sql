SELECT c.name, b.name, l.amount FROM loan l, customer c, branch b WHERE l.customer_id = c.customer_id AND l.branch_id = b.branch_id ORDER BY c.name, l.amount DESC;
