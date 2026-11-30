SELECT title, duration_sec
FROM track
WHERE duration_sec BETWEEN 150 AND 240
ORDER BY duration_sec ASC, title ASC;
