SELECT b.name, sum(a.balance) AS total FROM branch b, account a WHERE b.branch_id = a.branch_id GROUP BY b.name ORDER BY total DESC, b.name;
