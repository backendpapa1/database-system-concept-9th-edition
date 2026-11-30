SELECT al.title FROM album al WHERE NOT EXISTS (SELECT 1 FROM play p, track t WHERE p.track_id = t.track_id AND t.album_id = al.album_id) ORDER BY al.title;
