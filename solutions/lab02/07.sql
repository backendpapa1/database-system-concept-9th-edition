SELECT username, signup_date
FROM app_user
WHERE signup_date >= DATE '2023-01-01'
  AND signup_date < DATE '2024-01-01'
ORDER BY signup_date ASC, username ASC;
