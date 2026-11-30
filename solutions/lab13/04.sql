SELECT DISTINCT ar.name FROM artist ar, album al, track t WHERE ar.artist_id = al.artist_id AND al.album_id = t.album_id AND t.duration_sec > 270 ORDER BY ar.name;
