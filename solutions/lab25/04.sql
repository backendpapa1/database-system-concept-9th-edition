SELECT b.name, a.account_type, a.balance FROM branch b, account a WHERE b.branch_id = a.branch_id AND a.balance > 200000 ORDER BY b.name, a.balance DESC;
