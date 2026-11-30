-- Task 07
-- List users who signed up during 2023.
-- Columns, in this order: username | signup_date
-- Order by signup_date ascending, then username ascending.
--
-- Write your query below.

SELECT username, signup_date FROM app_user
WHERE EXTRACT (YEAR FROM signup_date) = 2023
ORDER BY signup_date ASC, username ASC;
