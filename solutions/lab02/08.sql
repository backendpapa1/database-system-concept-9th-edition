SELECT title, duration_sec
FROM track
WHERE explicit AND duration_sec > 180
ORDER BY duration_sec DESC, title ASC;
