CREATE TABLE orders (
    order_id      INT PRIMARY KEY,
    customer_id   INT NOT NULL REFERENCES customer(customer_id),
    restaurant_id INT NOT NULL REFERENCES restaurant(restaurant_id),
    order_time    TIMESTAMP NOT NULL,
    status        VARCHAR(20) NOT NULL,
    total_amount  NUMERIC(10,2) NOT NULL
);
