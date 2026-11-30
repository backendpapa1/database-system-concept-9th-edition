-- Task 10
-- Consider only savings accounts with a balance greater than 100000.
-- For each branch, show how many such accounts there are and their average balance
-- (rounded to 2 decimals). This is a WHERE-before-GROUP BY task.
-- Columns, in this order: branch_id | n | avg_balance
-- Order by branch_id ascending.
--
-- Write your query below.

SELECT b.branch_id, count(a.account_id) as n, ROUND(AVG(balance),2) as avg_balance FROM branch b, account a
WHERE a.branch_id = b.branch_id
    AND a.account_type = 'savings'
    AND a.balance > 100000
GROUP BY b.branch_id
ORDER BY branch_id ASC;
