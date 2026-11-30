-- Task 03
-- List every order line: the order, the product, and the quantity.
-- Columns, in this order: order_id | name | quantity
-- Order by order_id ascending, then product name ascending.
--
-- Write your query below.

SELECT order_item.order_id, name, order_item.quantity FROM orders, product,order_item
WHERE order_item.order_id = orders.order_id
    AND order_item.product_id = product.product_id
ORDER BY orders.order_id ASC ,name ASC;
