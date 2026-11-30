-- Food-delivery dataset used by the drill labs (and by lab 01's reference answer).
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

CREATE TABLE restaurant (
    restaurant_id INT PRIMARY KEY,
    name          VARCHAR(60) NOT NULL,
    city          VARCHAR(40) NOT NULL,
    rating        NUMERIC(2,1) CHECK (rating BETWEEN 0 AND 5),
    opened_on     DATE
);

CREATE TABLE menu_item (
    item_id       INT PRIMARY KEY,
    restaurant_id INT NOT NULL REFERENCES restaurant(restaurant_id),
    name          VARCHAR(60) NOT NULL,
    price         NUMERIC(8,2) NOT NULL CHECK (price > 0),
    category      VARCHAR(30) NOT NULL,
    is_available  BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE customer (
    customer_id    INT PRIMARY KEY,
    name           VARCHAR(60) NOT NULL,
    email          VARCHAR(80) NOT NULL UNIQUE,
    phone          VARCHAR(20),
    city           VARCHAR(40) NOT NULL,
    signup_date    DATE NOT NULL,
    loyalty_points INT NOT NULL DEFAULT 0
);

CREATE TABLE orders (
    order_id      INT PRIMARY KEY,
    customer_id   INT NOT NULL REFERENCES customer(customer_id),
    restaurant_id INT NOT NULL REFERENCES restaurant(restaurant_id),
    order_time    TIMESTAMP NOT NULL,
    status        VARCHAR(20) NOT NULL
                  CHECK (status IN ('pending', 'preparing', 'delivering', 'delivered', 'cancelled')),
    total_amount  NUMERIC(10,2) NOT NULL CHECK (total_amount >= 0)
);

CREATE TABLE order_item (
    order_id   INT NOT NULL REFERENCES orders(order_id),
    item_id    INT NOT NULL REFERENCES menu_item(item_id),
    quantity   INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(8,2) NOT NULL CHECK (unit_price > 0),
    PRIMARY KEY (order_id, item_id)
);

CREATE TABLE courier (
    courier_id   INT PRIMARY KEY,
    name         VARCHAR(60) NOT NULL,
    phone        VARCHAR(20) NOT NULL UNIQUE,
    vehicle_type VARCHAR(20) NOT NULL
                 CHECK (vehicle_type IN ('bike', 'scooter', 'car')),
    hired_on     DATE NOT NULL
);

CREATE TABLE delivery (
    delivery_id  INT PRIMARY KEY,
    order_id     INT NOT NULL UNIQUE REFERENCES orders(order_id),
    courier_id   INT NOT NULL REFERENCES courier(courier_id),
    picked_up_at TIMESTAMP,
    delivered_at TIMESTAMP
);
