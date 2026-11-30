CREATE TABLE courier (
    courier_id   INT PRIMARY KEY,
    name         VARCHAR(60) NOT NULL,
    phone        VARCHAR(20) NOT NULL,
    vehicle_type VARCHAR(20) NOT NULL,
    hired_on     DATE NOT NULL
);
