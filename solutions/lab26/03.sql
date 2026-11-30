SELECT b.name, count(*) AS n FROM branch b, account a WHERE b.branch_id = a.branch_id GROUP BY b.name ORDER BY n DESC, b.name;
