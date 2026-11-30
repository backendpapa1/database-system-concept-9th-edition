SELECT account_type, count(*) AS n, sum(balance) AS total FROM account GROUP BY account_type ORDER BY account_type;
