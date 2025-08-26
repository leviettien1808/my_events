INSERT INTO events (name, date_planned, description, max_participants, min_age) VALUES
('My first event', '2024-07-01 18:00:00', 'This is my first event description', 100, 18),
('Summer Festival', '2024-08-15 12:00:00', 'Join us for a fun summer festival with music, food, and games!', 500, 1),
('Tech Conference 2024', '2024-09-10 09:00:00', 'A conference for tech enthusiasts to learn about the latest trends in technology.', 300, 16),
('Art Exhibition', '2024-10-05 10:00:00', 'Explore contemporary art from local and international artists.', 200, 12),
('Charity Run', '2024-11-20 07:00:00', 'Participate in a charity run to support local communities.', 150, 10);

UPDATE events
SET min_age = 16
WHERE id = 1;