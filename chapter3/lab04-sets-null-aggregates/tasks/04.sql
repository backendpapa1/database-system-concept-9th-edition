-- Task 04
-- List every city that appears in the branch table or the customer table,
-- once each. Use UNION.
-- Columns, in this order: city
-- Order by city ascending.
--
-- Write your query below.

SELECT city FROM branch
UNION
SELECT city FROM customer
ORDER BY city ASC;
