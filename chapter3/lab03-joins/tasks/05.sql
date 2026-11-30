-- Task 05
-- List delivered orders placed in 2024, with the customer's city.
-- Columns, in this order: name | city | order_date
-- Order by order_date ascending, then name ascending.
--
-- Write your query below.

SELECT name, city, order_date FROM customer, orders
WHERE orders.customer_id = customer.customer_id
    AND EXTRACT(YEAR FROM orders.order_date) = 2024
    AND status = 'delivered'
    ORDER BY order_date ASC, name DESC;
