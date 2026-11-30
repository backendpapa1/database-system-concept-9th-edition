-- Task 05
-- Create table order_item:
--   order_id   INT            not null, foreign key -> orders(order_id)
--   item_id    INT            not null, foreign key -> menu_item(item_id)
--   quantity   INT            not null
--   unit_price NUMERIC(8,2)   not null
--   primary key (order_id, item_id)
--
-- Write your CREATE TABLE below.

CREATE TABLE order_item(
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    item_id INT NOT NULL REFERENCES menu_item(item_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(8,2) NOT NULL CHECK (unit_price > 0),
    PRIMARY KEY (order_id, item_id)
);
