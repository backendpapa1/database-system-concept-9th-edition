/*
Count distinct course IDs in teaches for Spring 2018.
*/

SELECT DISTINCT ID FROM teaches
WHERE semester='Spring' AND year=2018;
