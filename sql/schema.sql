-- Library Management System — schema
-- Author: Rumman Saqib
-- Works in MySQL (phpMyAdmin) and SQLite.

CREATE TABLE authors (
  author_id   INTEGER PRIMARY KEY,
  name        VARCHAR(100) NOT NULL,
  country     VARCHAR(60)
);

CREATE TABLE books (
  book_id     INTEGER PRIMARY KEY,
  title       VARCHAR(200) NOT NULL,
  author_id   INTEGER NOT NULL REFERENCES authors(author_id),
  category    VARCHAR(60),
  isbn        VARCHAR(20) UNIQUE,
  copies      INTEGER NOT NULL DEFAULT 1 CHECK (copies >= 0)
);

CREATE TABLE members (
  member_id   INTEGER PRIMARY KEY,
  name        VARCHAR(100) NOT NULL,
  email       VARCHAR(120) UNIQUE,
  joined_on   DATE NOT NULL
);

CREATE TABLE loans (
  loan_id     INTEGER PRIMARY KEY,
  book_id     INTEGER NOT NULL REFERENCES books(book_id),
  member_id   INTEGER NOT NULL REFERENCES members(member_id),
  issued_on   DATE NOT NULL,
  due_on      DATE NOT NULL,
  returned_on DATE              -- NULL while the book is still out
);

-- Copies currently on the shelf for each book
CREATE VIEW book_availability AS
SELECT b.book_id, b.title, a.name AS author, b.copies,
       b.copies - COUNT(l.loan_id) AS available
FROM books b
JOIN authors a ON a.author_id = b.author_id
LEFT JOIN loans l ON l.book_id = b.book_id AND l.returned_on IS NULL
GROUP BY b.book_id, b.title, a.name, b.copies;
