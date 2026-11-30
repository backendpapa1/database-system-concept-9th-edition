-- Task 06
-- Create table courier:
--   courier_id   INT            primary key
--   name         VARCHAR(60)    not null
--   phone        VARCHAR(20)    not null
--   vehicle_type VARCHAR(20)    not null
--   hired_on     DATE           not null
--
-- Write your CREATE TABLE below.

CREATE TABLE courier(
    courier_id INT,
    name VARCHAR(60) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    vehicle_type VARCHAR(20) NOT NULL CHECK (vehicle_type IN ('bike','scooter','car')),
    hired_on DATE NOT NULL,
    PRIMARY KEY (courier_id)
);
