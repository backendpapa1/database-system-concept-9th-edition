SELECT title
FROM track
WHERE lower(title) LIKE '%love%'
ORDER BY title ASC;
