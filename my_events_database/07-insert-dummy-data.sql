INSERT INTO tags (name) VALUES
('Music'),
('Art'),
('Technology'),
('Sports'),
('Education'),
('Health'),
('Business'),
('Food & Drink'),
('Travel'),
('Networking');

INSERT INTO cities (name) VALUES
('New York'),
('Los Angeles'),
('Chicago'),
('Houston'),
('Phoenix');

INSERT INTO locations (title, street, house_number, postal_code, city_name) VALUES
('Central Park', '5th Ave', '59', '10022', 'New York'),
('Griffith Observatory', '2800 E Observatory Rd', '', '90027', 'Los Angeles'),
('Millennium Park', '201 E Randolph St', '', '60601', 'Chicago'),
('Space Center Houston', '1601 E NASA Pkwy', '', '77058', 'Houston'),
('Desert Botanical Garden', '1201 N Galvin Pkwy', '', '85008', 'Phoenix'),
(NULL, '334 Furman St', '', '11201', 'New York');

INSERT INTO users (first_name, last_name, birthdate, email) VALUES
('John', 'Doe', '1990-01-15', 'john@test.com'),
('Jane', 'Smith', '1985-05-20', 'jane@test.com'),
('Alice', 'Johnson', '1992-07-30', 'alice@test.com'),
('Bob', 'Brown', '1988-11-12', 'bob@test.com'),
('Charlie', 'Davis', '1995-03-25', 'charlie@test.com');

INSERT INTO organizers (user_id, password) VALUES
(1, 'hashed_password_1'),
(2, 'hashed_password_2');

INSERT INTO events (name, date_planned, image, description, max_participants, min_age, location_id, organizer_id) VALUES
('Summer Music Festival', '2024-06-15 18:00:00', 'http://example.com/image1.jpg', 'An exciting outdoor music festival featuring top artists.', 500, 18, 1, 1),
('Art Exhibition Opening', '2024-07-10 19:00:00', 'http://example.com/image2.jpg', 'Join us for the grand opening of a contemporary art exhibition.', 200, 16, 2, 2),
('Tech Conference 2024', '2024-08-05 09:00:00', 'http://example.com/image3.jpg', 'A conference for tech enthusiasts and professionals.', 300, 21, 3, 1),
('City Marathon', '2024-09-20 07:00:00', 'http://example.com/image4.jpg', 'Annual city marathon open to runners of all levels.', 1000, 16, 4, 2),
('Food & Wine Tasting', '2024-10-12 17:00:00', 'http://example.com/image5.jpg', 'An evening of gourmet food and fine wines.', 150, 21, 5, 1);

INSERT INTO events_tags (event_id, tag_name) VALUES
(1, 'Music'),
(1, 'Food & Drink'),
(2, 'Art'),
(3, 'Technology'),
(3, 'Networking'),
(4, 'Sports'),
(5, 'Food & Drink'),
(5, 'Travel');

INSERT INTO events_users (event_id, user_id) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 4),
(4, 5),
(5, 1),
(5, 3);