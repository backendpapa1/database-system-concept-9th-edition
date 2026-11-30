-- Task 08
-- Alter the customer table: add a column
--   loyalty_points INT
--
-- (The book's alter table add assigns NULL to existing rows.)
--
-- Write your ALTER TABLE below.

ALTER TABLE customer ADD loyalty_points INT NOT NULL DEFAULT 0;
