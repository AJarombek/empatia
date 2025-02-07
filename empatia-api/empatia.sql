DROP TABLE IF EXISTS post;

CREATE TABLE post (
    id INTEGER NOT NULL PRIMARY KEY,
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
    email TEXT NOT NULL,
    phone TEXT,
    avatar_uri TEXT
);

INSERT INTO user (username, password, first_name, last_name, email, phone, avatar_uri)
VALUES ('andy', 'abc123', 'Andy', 'Jarombek', 'andrew@jarombek.com', '1-877-CASH-NOW', NULL);

INSERT INTO post (title, content, uri, username, creation_date, modification_date, deleted)
VALUES ('First Post', 'Welcome to Empatia', '', 'andy', '2025-02-05 11:24:00', NULL, NULL);