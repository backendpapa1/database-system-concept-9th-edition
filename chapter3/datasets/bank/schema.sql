-- Shared neo-bank dataset for the drill labs.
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

CREATE TABLE branch (
    branch_id INT PRIMARY KEY,
    name      VARCHAR(40) NOT NULL,
    city      VARCHAR(40) NOT NULL
);

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    name        VARCHAR(60) NOT NULL,
    city        VARCHAR(40) NOT NULL,
    phone       VARCHAR(20)
);

CREATE TABLE account (
    account_id   INT PRIMARY KEY,
    customer_id  INT NOT NULL REFERENCES customer(customer_id),
    branch_id    INT NOT NULL REFERENCES branch(branch_id),
    account_type VARCHAR(20) NOT NULL
                 CHECK (account_type IN ('savings', 'current', 'fixed')),
    balance      NUMERIC(12,2) NOT NULL CHECK (balance >= 0),
    opened_on    DATE NOT NULL
);

CREATE TABLE txn (
    txn_id     BIGINT PRIMARY KEY,
    account_id INT NOT NULL REFERENCES account(account_id),
    txn_time   TIMESTAMP NOT NULL,
    amount     NUMERIC(12,2) NOT NULL CHECK (amount > 0),
    kind       VARCHAR(10) NOT NULL CHECK (kind IN ('credit', 'debit'))
);

CREATE TABLE loan (
    loan_id     INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customer(customer_id),
    branch_id   INT NOT NULL REFERENCES branch(branch_id),
    amount      NUMERIC(12,2) NOT NULL CHECK (amount > 0),
    status      VARCHAR(20) NOT NULL
                CHECK (status IN ('active', 'closed', 'defaulted'))
);
