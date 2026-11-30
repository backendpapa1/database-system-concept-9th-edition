SELECT al.title, ar.name FROM album al, artist ar WHERE al.artist_id = ar.artist_id AND ar.country = 'Nigeria' ORDER BY al.title;
