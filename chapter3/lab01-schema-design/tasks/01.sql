-- Task 01
-- Create table restaurant:
--   restaurant_id  INT            primary key
--   name           VARCHAR(60)    not null
--   city           VARCHAR(40)    not null
--   rating         NUMERIC(2,1)
--   opened_on      DATE
--
-- Write your CREATE TABLE below.

CREATE TABLE restaurant(
    restaurant_id INT,
    name VARCHAR(60) NOT NULL,
    city VARCHAR(40) NOT NULL,
    rating NUMERIC(2,1) CHECK (rating BETWEEN 0 AND 5),
    opened_on DATE,
    PRIMARY KEY (restaurant_id)
);
