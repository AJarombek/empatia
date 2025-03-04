DROP TABLE IF EXISTS post;

CREATE TABLE post (
    id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    content TEXT,
    uri TEXT NOT NULL,
    username TEXT NOT NULL,
    creation_date NUMERIC NOT NULL,
    modification_date NUMERIC,
    deleted NUMERIC
);

DROP TABLE IF EXISTS user;

CREATE TABLE IF NOT EXISTS user (
    username TEXT NOT NULL PRIMARY KEY,
    password TEXT NOT NULL,
    first_name TEXT NOT NULL,
    last_name TEXT,
    location TEXT,
    email TEXT NOT NULL,
    phone TEXT,
    avatar_uri TEXT
);

INSERT INTO user (username, password, first_name, last_name, location, email, phone, avatar_uri)
VALUES ('andy', 'abc123', 'Andy', 'Jarombek', 'New York, NY', 'andrew@jarombek.com', '1-877-CASH-NOW', NULL);

INSERT INTO post (title, content, uri, username, creation_date, modification_date, deleted)
VALUES ('First Post', 'Welcome to Empatia', '', 'andy', '2025-02-05T11:24:00Z', NULL, NULL);

INSERT INTO post (title, content, uri, username, creation_date, modification_date, deleted)
VALUES ('Post Workout Cookies', 'Amanda finally got me to go to Levain!', '', 'andy', '2025-02-22T12:10:00Z', NULL, NULL);
