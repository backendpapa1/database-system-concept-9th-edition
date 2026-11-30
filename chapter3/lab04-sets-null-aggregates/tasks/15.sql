-- Task 15 — boolean aggregation
-- For each branch that has at least one loan, show whether EVERY loan at that
-- branch is active. (Branches with no loans should not appear.)
-- Use the every() aggregate.
-- Columns, in this order: branch_id | all_active
-- Order by branch_id ascending.
--
-- Write your query below.

SELECT branch.branch_id, every(status = 'active') as all_active FROM loan, branch
WHERE loan.branch_id = branch.branch_id
GROUP BY branch.branch_id
ORDER BY branch.branch_id ASC;
