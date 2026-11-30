SELECT aircraft, count(*) AS n, round(avg(base_price), 2) AS avg_price FROM flight GROUP BY aircraft ORDER BY aircraft;
