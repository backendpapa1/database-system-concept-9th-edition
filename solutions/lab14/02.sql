SELECT al.genre, round(avg(t.duration_sec), 1) AS avg_duration FROM album al, track t WHERE al.album_id = t.album_id GROUP BY al.genre ORDER BY al.genre;
