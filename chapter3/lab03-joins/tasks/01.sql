-- Task 01
-- List every order with the name of the customer who placed it.
-- Columns, in this order: order_id | name | order_date
-- Order by order_id ascending.
--
-- Write your query below.

SELECT order_id, name, order_date FROM customer, orders
WHERE orders.customer_id = customer.customer_id
ORDER by order_id ASC;
