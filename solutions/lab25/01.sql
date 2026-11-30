SELECT a.account_id, c.name, b.name, a.balance FROM account a, customer c, branch b WHERE a.customer_id = c.customer_id AND a.branch_id = b.branch_id ORDER BY a.account_id;
