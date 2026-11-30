-- Task 07
-- Create table delivery:
--   delivery_id   INT         primary key
--   order_id      INT         not null, foreign key -> orders(order_id)
--   courier_id    INT         not null, foreign key -> courier(courier_id)
--   picked_up_at  TIMESTAMP   (may be null)
--   delivered_at  TIMESTAMP   (may be null)
--
-- Write your CREATE TABLE below.

CREATE TABLE delivery(
    delivery_id INT,
    order_id INT NOT NULL UNIQUE REFERENCES orders(order_id),
    courier_id INT NOT NULL REFERENCES courier(courier_id),
    picked_up_at TIMESTAMP,
    delivered_at TIMESTAMP
);
