-- MySQL
CREATE TABLE events (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(300) NOT NULL CHECK (LENGTH(name) > 5),
    date_planned TIMESTAMP NOT NULL,
    image VARCHAR(300),
    description TEXT NOT NULL,
    max_participants INTEGER CHECK (max_participants > 0),
    min_age INTEGER CHECK (min_age > 0)
);

-- Postgres
CREATE TABLE events (
    id SERIAL PRIMARY KEY,
    name VARCHAR(300) NOT NULL CHECK (LENGTH(name) > 5),
    date_planned TIMESTAMP NOT NULL,
    image VARCHAR(300),
    description TEXT NOT NULL,
    max_participants INTEGER CHECK (max_participants > 0),
    min_age INTEGER CHECK (min_age > 0)
);

-- SQLite
CREATE TABLE events (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL CHECK (LENGTH(name) > 5),
    date_planned TEXT DEFAULT (datetime('now', 'localtime')),
    image TEXT,
    description TEXT NOT NULL,
    max_participants INTEGER CHECK (max_participants > 0),
    min_age INTEGER CHECK (min_age > 0)
);