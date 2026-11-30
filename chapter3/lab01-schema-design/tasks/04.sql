-- Task 04
-- Create table orders:
--   order_id      INT            primary key
--   customer_id   INT            not null, foreign key -> customer(customer_id)
--   restaurant_id INT            not null, foreign key -> restaurant(restaurant_id)
--   order_time    TIMESTAMP      not null
--   status        VARCHAR(20)    not null
--   total_amount  NUMERIC(10,2)  not null
--
-- Write your CREATE TABLE below.

CREATE TABLE orders(
    order_id INT,
    customer_id INT NOT NULL REFERENCES customer(customer_id),
    restaurant_id INT NOT NULL REFERENCES restaurant(restaurant_id),
    order_time TIMESTAMP NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('pending', 'preparing', 'delivering', 'delivered', 'cancelled')),
    total_amount NUMERIC(10,2) NOT NULL CHECK (total_amount > 0),
    PRIMARY KEY (order_id)
);
