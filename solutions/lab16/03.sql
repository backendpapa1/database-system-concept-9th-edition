SELECT DISTINCT ar.name FROM artist ar WHERE ar.artist_id IN (SELECT al.artist_id FROM album al WHERE al.genre = 'R&B') ORDER BY ar.name;
