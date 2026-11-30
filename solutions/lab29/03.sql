SELECT b.name FROM branch b WHERE NOT EXISTS (SELECT 1 FROM loan l WHERE l.branch_id = b.branch_id) ORDER BY b.name;
