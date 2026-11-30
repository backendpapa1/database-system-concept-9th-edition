SELECT branch_id, count(*) AS n, round(avg(balance), 2) AS avg_balance
FROM account
WHERE account_type = 'savings' AND balance > 100000
GROUP BY branch_id
ORDER BY branch_id;
