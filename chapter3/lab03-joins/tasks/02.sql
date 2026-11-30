-- Task 02
-- List the products in order 1002, with the quantity ordered.
-- Columns, in this order: name | quantity
-- Order by product name ascending.
--
-- Write your query below.

SELECT name, quantity FROM order_item,product
WHERE order_item.order_id = 1002
    AND order_item.product_id = product.product_id
ORDER BY name ASC;
