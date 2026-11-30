-- Task 08
-- For each account_type, show the average balance, rounded to 2 decimals.
-- Columns, in this order: account_type | avg_balance
-- Order by account_type ascending.
--
-- Write your query below.

SELECT account_type, ROUND(AVG(balance),2) AS avg_balance FROM account
GROUP BY account_type
ORDER BY account_type ASC;
