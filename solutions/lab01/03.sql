CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    name        VARCHAR(60) NOT NULL,
    email       VARCHAR(80) NOT NULL,
    phone       VARCHAR(20),
    city        VARCHAR(40) NOT NULL,
    signup_date DATE NOT NULL
);
