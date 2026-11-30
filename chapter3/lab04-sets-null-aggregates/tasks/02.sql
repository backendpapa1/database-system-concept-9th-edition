-- Task 02
-- List the customer_id of every customer who has BOTH an account and a loan.
-- Use a set operation.
-- Columns, in this order: customer_id
-- Order by customer_id ascending.
--
-- Write your query below.

(SELECT customer_id FROM account)
INTERSECT
(SELECT customer_id FROM loan)
ORDER BY customer_id ASC;
