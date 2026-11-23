/*
Create a table called advisor with advisor_id VARCHAR(5) as primary key, advisor_name VARCHAR(30) NOT NULL,
and dept_name VARCHAR(20) referencing department.
*/

CREATE TABLE advisor(
    advisor_id VARCHAR(5),
    advisor_name VARCHAR(30) NOT NULL,
    dept_name VARCHAR(20) REFERENCES department(dept_name),
    PRIMARY KEY (advisor_id)
)
