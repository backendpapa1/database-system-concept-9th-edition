-- Task 05
-- Now list every city value from branch and from customer, but KEEP duplicates.
-- Use UNION ALL. Compare the row count with task 04.
-- Columns, in this order: city
-- Order by city ascending.
--
-- Write your query below.

SELECT city FROM branch
UNION ALL
SELECT city FROM customer
ORDER BY city ASC;
