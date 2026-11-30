CREATE TABLE order_item (
    order_id   INT NOT NULL REFERENCES orders(order_id),
    item_id    INT NOT NULL REFERENCES menu_item(item_id),
    quantity   INT NOT NULL,
    unit_price NUMERIC(8,2) NOT NULL,
    PRIMARY KEY (order_id, item_id)
);
