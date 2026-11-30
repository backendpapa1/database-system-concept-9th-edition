SELECT title, duration_sec FROM track WHERE duration_sec > (SELECT avg(duration_sec) FROM track) ORDER BY duration_sec DESC, title;
