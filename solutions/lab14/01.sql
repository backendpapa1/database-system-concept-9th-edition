SELECT al.title, count(*) AS n FROM album al, track t WHERE al.album_id = t.album_id GROUP BY al.title ORDER BY n DESC, al.title;
