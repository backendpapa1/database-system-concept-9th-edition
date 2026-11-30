-- Task 10
-- List all users with their country, plan, and signup date.
-- Columns, in this order: country | plan | signup_date
-- Order by country ascending, then plan ascending, then signup_date descending.
--
-- Write your query below.

SELECT country, plan, signup_date FROM app_user
ORDER BY country ASC, plan ASC, signup_date DESC;
