SELECT * FROM events
WHERE date_planned >= '2024-08-01' AND min_age <= 18
ORDER BY id DESC;