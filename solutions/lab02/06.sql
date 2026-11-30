SELECT title, round(duration_sec / 60.0, 1) AS minutes
FROM track
ORDER BY minutes DESC, title ASC;
