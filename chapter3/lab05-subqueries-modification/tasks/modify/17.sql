-- Task 17 — DELETE
-- Delete the payment rows for every cancelled booking, then delete the
-- cancelled bookings themselves.
--
-- The payment foreign key is a plain reference: PostgreSQL will reject
-- deleting a booking while a payment still points at it. Delete the
-- children first.
--
-- Write both DELETE statements below.

