SELECT u.username, count(*) AS n FROM app_user u, play p WHERE u.user_id = p.user_id GROUP BY u.username HAVING count(*) > 3 ORDER BY n DESC, u.username;
