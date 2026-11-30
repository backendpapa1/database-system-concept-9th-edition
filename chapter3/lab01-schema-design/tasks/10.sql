-- Task 10
-- Practice dropping a column:
--   1. add a column  nickname VARCHAR(20)  to customer
--   2. drop it again
-- The final state must NOT contain a customer.nickname column.
--
-- Write both ALTER TABLE statements below.

ALTER TABLE customer ADD nickname VARCHAR(20);

ALTER TABLE customer DROP nickname;
