CREATE TABLE delivery (
    delivery_id  INT PRIMARY KEY,
    order_id     INT NOT NULL REFERENCES orders(order_id),
    courier_id   INT NOT NULL REFERENCES courier(courier_id),
    picked_up_at TIMESTAMP,
    delivered_at TIMESTAMP
);
