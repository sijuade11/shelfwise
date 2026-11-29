# ShelfWise Library Management Database

A SQLite database project for the SkillMe SQL / Databases internship. Week 2 builds on the Week 1 library data by normalising authors and adding relational constraints, JOINs, and grouping queries.

## Week 1: Tables, data, and first queries

The original database contains 20 books, 10 members, and 25 sample loans. Week 1 created the books, members, and loans tables and used SELECT, WHERE, ORDER BY, LIMIT, and LIKE queries.

## Week 2: Relationships, JOINs, and grouping

### Normalisation change

In Week 1, author names were repeated in books.author, while loans stored borrower_name and book_title alongside their IDs. In Week 2, authors are stored once in the authors table, and books.author_id references the author. Loans store member_id and book_id; JOINs retrieve member names and book titles. This reduces repeated text and prevents inconsistent copies of the same names and titles.

The schema also adds foreign keys, required fields, unique member emails, and date checks. returned_on stays NULL while a loan is still active.

### Files

| File | Purpose |
| --- | --- |
| schema.sql | Creates the normalised Week 2 tables, relationships, and constraints |
| seed.sql | Loads the Week 1 sample data into the Week 2 schema |
| queries_week1.sql | Week 1 practice queries |
| queries_week2.sql | Nine JOIN, LEFT JOIN, and GROUP BY queries |
| constraint_check.sql | Attempts a loan with a nonexistent member to demonstrate foreign-key rejection |
| shelfwise.db | Week 2 database for DB Browser |
| shelfwise_week1_backup.db | Preserved Week 1 database before normalisation |

### Open and review in DB Browser for SQLite

1. Open shelfwise.db in DB Browser. It is the Week 2 database.
2. Use Browse Data to inspect authors, books, members, and loans.
3. Open queries_week1.sql or queries_week2.sql in Execute SQL and run each numbered query individually.
4. Run constraint_check.sql. SQLite should report FOREIGN KEY constraint failed, because the test loan refers to member ID 9999, which does not exist. Save a screenshot of the SQL and error separately as the required evidence.

### Rebuild from scripts

Create an empty SQLite database, then run schema.sql followed by seed.sql in the same DB Browser connection. The scripts enable foreign keys; SQLite requires PRAGMA foreign_keys = ON; for each active connection.

The Week 2 seed data contains 15 authors, 20 books, 10 members, and 25 loans.

