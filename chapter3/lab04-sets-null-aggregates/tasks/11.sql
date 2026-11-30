-- Task 11
-- Show how many DIFFERENT customers hold at least one account.
-- Columns, in this order: n
--
-- Write your query below.

SELECT count(DISTINCT customer_id) AS n  FROM account;
