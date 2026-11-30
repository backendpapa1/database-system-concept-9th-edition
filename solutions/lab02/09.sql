SELECT play_id, user_id, track_id, played_at
FROM play
WHERE NOT completed
ORDER BY played_at ASC;
