SELECT p.play_id, u.username, t.title FROM play p, app_user u, track t WHERE p.user_id = u.user_id AND p.track_id = t.track_id ORDER BY p.play_id;
