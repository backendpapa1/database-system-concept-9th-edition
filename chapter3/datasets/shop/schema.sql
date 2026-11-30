-- Shared e-commerce dataset for the drill labs.
-- Clear any previous lab's tables. This is a lab database; do not point
-- this at a schema that holds data you care about.
SET client_min_messages TO warning;
DROP TABLE IF EXISTS
    restaurant, menu_item, customer, orders, order_item, courier, delivery,
    artist, album, track, app_user, play,
    product, review,
    branch, account, txn, loan,
    airport, flight, passenger, booking, payment
CASCADE;

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    name        VARCHAR(60) NOT NULL,
    city        VARCHAR(40) NOT NULL,
    email       VARCHAR(80) NOT NULL UNIQUE,
    joined_on   DATE NOT NULL
);

CREATE TABLE product (
    product_id INT PRIMARY KEY,
    name       VARCHAR(60) NOT NULL,
    category   VARCHAR(30) NOT NULL,
    price      NUMERIC(8,2) NOT NULL CHECK (price > 0),
    stock      INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customer(customer_id),
    order_date  DATE NOT NULL,
    status      VARCHAR(20) NOT NULL
                CHECK (status IN ('pending', 'shipped', 'delivered', 'cancelled'))
);

CREATE TABLE order_item (
    order_id   INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES product(product_id),
    quantity   INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(8,2) NOT NULL CHECK (unit_price > 0),
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE review (
    review_id   INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customer(customer_id),
    product_id  INT NOT NULL REFERENCES product(product_id),
    rating      INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment     TEXT,
    reviewed_on DATE NOT NULL
);
