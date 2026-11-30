SELECT name, city
FROM customer
WHERE (city = 'Lagos' AND phone IS NOT NULL)
   OR (city = 'Abuja' AND phone IS NULL)
ORDER BY name;
