-- Task 08
-- List the distinct names of products that appear in at least one delivered order.
-- Columns, in this order: name
-- Order by name ascending.
--
-- Write your query below.

SELECT DISTINCT name FROM product,orders,order_item
WHERE product.product_id = order_item.product_id
    AND orders.status = 'delivered'
    AND orders.order_id = order_item.order_id
ORDER BY name ASC;
