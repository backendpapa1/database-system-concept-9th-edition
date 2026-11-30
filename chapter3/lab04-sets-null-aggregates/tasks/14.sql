-- Task 14
-- For each branch name, show the total amount of all transactions on accounts
-- held at that branch. You will need branch, account, and txn.
-- Columns, in this order: branch name | total amount
-- Order by branch name ascending.
--
-- Write your query below.

SELECT branch.name as name, SUM(txn.amount) as total FROM branch,account, txn
WHERE txn.account_id = account.account_id
    AND account.branch_id = branch.branch_id
GROUP BY branch.name
ORDER BY branch.name ASC;
