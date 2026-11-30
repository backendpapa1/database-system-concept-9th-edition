SELECT u.username, count(*) AS n FROM app_user u, play p WHERE u.user_id = p.user_id GROUP BY u.username ORDER BY n DESC, u.username;
