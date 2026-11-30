SELECT origin, n
FROM (
    SELECT origin, count(*) AS n
    FROM flight
    GROUP BY origin
) AS departures
WHERE n > 1
ORDER BY origin;
