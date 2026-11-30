SELECT DISTINCT u.username FROM app_user u, play p, track t, album al WHERE u.user_id = p.user_id AND p.track_id = t.track_id AND t.album_id = al.album_id AND al.title = 'SOS' ORDER BY u.username;
