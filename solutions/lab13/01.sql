SELECT t.title, al.title, ar.name FROM track t, album al, artist ar WHERE t.album_id = al.album_id AND al.artist_id = ar.artist_id ORDER BY t.title;
