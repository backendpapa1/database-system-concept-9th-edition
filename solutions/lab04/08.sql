SELECT account_type, round(avg(balance), 2) AS avg_balance
FROM account
GROUP BY account_type
ORDER BY account_type;
