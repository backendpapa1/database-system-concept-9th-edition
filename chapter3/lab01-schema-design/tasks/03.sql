-- Task 03
-- Create table customer:
--   customer_id  INT            primary key
--   name         VARCHAR(60)    not null
--   email        VARCHAR(80)    not null
--   phone        VARCHAR(20)    (may be null)
--   city         VARCHAR(40)    not null
--   signup_date  DATE           not null
--
-- Write your CREATE TABLE below.

CREATE TABLE customer(
    customer_id INT,
    name VARCHAR(60) NOT NULL,
    email VARCHAR(80) NOT NULL UNIQUE,
    phone VARCHAR(20),
    city VARCHAR(40),
    signup_date DATE,
    PRIMARY KEY (customer_id)
);
