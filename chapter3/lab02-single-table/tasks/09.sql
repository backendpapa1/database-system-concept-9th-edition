-- Task 09
-- List plays that were not completed.
-- Columns, in this order: play_id | user_id | track_id | played_at
-- Order by played_at ascending.
--
-- Write your query below.

SELECT play_id, user_id, track_id, played_at FROM play
WHERE completed IS FALSE
ORDER BY played_at ASC;
