-- Task 01
-- List the customer_id of every customer who has an account OR a loan.
-- Use a set operation; do not use DISTINCT.
-- Columns, in this order: customer_id
-- Order by customer_id ascending.
--
-- Write your query below.

(SELECT c.customer_id FROM customer c, account a
WHERE a.customer_id = c.customer_id)

UNION

(SELECT c.customer_id FROM customer c, loan l
WHERE l.customer_id = c.customer_id)

ORDER BY customer_id ASC;
