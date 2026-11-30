SELECT category, round(avg(price), 2) AS avg_price FROM menu_item GROUP BY category ORDER BY category;
