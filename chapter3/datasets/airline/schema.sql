-- Shared airline dataset for the drill labs.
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

CREATE TABLE airport (
    code    CHAR(3) PRIMARY KEY,
    name    VARCHAR(60) NOT NULL,
    city    VARCHAR(40) NOT NULL,
    country VARCHAR(40) NOT NULL
);

CREATE TABLE flight (
    flight_id   INT PRIMARY KEY,
    flight_no   VARCHAR(10) NOT NULL,
    origin      CHAR(3) NOT NULL REFERENCES airport(code),
    destination CHAR(3) NOT NULL REFERENCES airport(code),
    departs_at  TIMESTAMP NOT NULL,
    arrives_at  TIMESTAMP NOT NULL,
    aircraft    VARCHAR(20),
    base_price  NUMERIC(10,2) NOT NULL CHECK (base_price > 0),
    CHECK (arrives_at > departs_at)
);

CREATE TABLE passenger (
    passenger_id INT PRIMARY KEY,
    name         VARCHAR(60) NOT NULL,
    email        VARCHAR(80) NOT NULL UNIQUE,
    phone        VARCHAR(20),
    country      VARCHAR(40) NOT NULL
);

CREATE TABLE booking (
    booking_id   INT PRIMARY KEY,
    passenger_id INT NOT NULL REFERENCES passenger(passenger_id),
    flight_id    INT NOT NULL REFERENCES flight(flight_id),
    booked_at    TIMESTAMP NOT NULL,
    seat         VARCHAR(4),
    fare         NUMERIC(10,2) NOT NULL CHECK (fare >= 0),
    status       VARCHAR(20) NOT NULL
                 CHECK (status IN ('confirmed', 'cancelled', 'checked_in'))
);

CREATE TABLE payment (
    payment_id BIGINT PRIMARY KEY,
    booking_id INT NOT NULL REFERENCES booking(booking_id),
    amount     NUMERIC(10,2) NOT NULL CHECK (amount > 0),
    method     VARCHAR(20) NOT NULL CHECK (method IN ('card', 'transfer', 'cash')),
    paid_at    TIMESTAMP NOT NULL
);
