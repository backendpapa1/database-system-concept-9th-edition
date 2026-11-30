SELECT username || ' (' || country || ')' AS label
FROM app_user
WHERE plan = 'premium'
ORDER BY label ASC;
