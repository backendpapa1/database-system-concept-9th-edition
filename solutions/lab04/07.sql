SELECT count(*) AS total_customers,
       count(phone) AS with_phone,
       count(DISTINCT city) AS distinct_cities
FROM customer;
