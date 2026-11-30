-- Task 09
-- For each branch, show the total loan amount, but only for branches whose
-- total is greater than 500000.
-- Use HAVING with the aggregate expression itself (an output alias will not work).
-- Columns, in this order: branch_id | total
-- Order by total descending, then branch_id ascending.
--
-- Write your query below.

SELECT b.branch_id, sum(amount) AS total FROM branch b, loan
WHERE loan.branch_id = b.branch_id
GROUP BY b.branch_id
HAVING sum(amount) > 500000
ORDER BY total DESC, b.branch_id ASC;
