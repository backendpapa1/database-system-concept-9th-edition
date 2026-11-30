SELECT b.name, sum(t.amount) AS total
FROM branch b, account a, txn t
WHERE b.branch_id = a.branch_id
  AND a.account_id = t.account_id
GROUP BY b.name
ORDER BY b.name;
