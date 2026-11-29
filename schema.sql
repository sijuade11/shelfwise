-- ShelfWise Week 2 schema
-- Run this on a new/empty SQLite database. It normalizes author data and
-- enforces relationships and basic data rules.
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS authors (
    author_id INTEGER PRIMARY KEY,
    author_name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS books (
    book_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    author_id INTEGER NOT NULL,
    genre TEXT,
    published_year INTEGER,
    available_copies INTEGER NOT NULL CHECK (available_copies >= 0),
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

CREATE TABLE IF NOT EXISTS members (
    member_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE,
    joined_on TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS loans (
    loan_id INTEGER PRIMARY KEY,
    member_id INTEGER NOT NULL,
    book_id INTEGER NOT NULL,
    borrowed_on TEXT NOT NULL,
    due_on TEXT NOT NULL,
    returned_on TEXT,
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    CHECK (date(borrowed_on) IS NOT NULL AND date(due_on) IS NOT NULL
           AND date(due_on) >= date(borrowed_on)),
    CHECK (returned_on IS NULL OR (date(returned_on) IS NOT NULL
           AND date(returned_on) >= date(borrowed_on)))
);
