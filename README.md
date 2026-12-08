# ShelfWise Library Management Database

A SQLite database project for the SkillMe SQL / Databases internship. Week 2 builds on the Week 1 library data by normalising authors and adding relational constraints, JOINs, and grouping queries.

## Week 1: Tables, data, and first queries

The original database contains 20 books, 10 members, and 25 sample loans. Week 1 created the books, members, and loans tables and used SELECT, WHERE, ORDER BY, LIMIT, and LIKE queries.

## Week 2: Relationships, JOINs, and grouping

### Normalisation change

In Week 1, author names were repeated in books.author, while loans stored borrower_name and book_title alongside their IDs. In Week 2, authors are stored once in the authors table, and books.author_id references the author. Loans store member_id and book_id; JOINs retrieve member names and book titles. This reduces repeated text and prevents inconsistent copies of the same names and titles.

The schema also adds foreign keys, required fields, unique member emails, and date checks. `returned_on` stays `NULL` while a loan is still active.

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

## Week 3: Subqueries, views, and indexes

Week 3 preserves the Week 2 database and adds a separate 225-loan build for query-plan practice. The original 25 loan rows remain unchanged; `seed_week3.sql` adds 200 deterministic sample loans.

### Files

| File | Purpose |
| --- | --- |
| `seed_week3.sql` | Adds 200 reproducible loan rows to the Week 2 seed data |
| `queries_week3.sql` | Three subquery examples, a CTE rewrite, two views, index creation, and query-plan statements |
| `shelfwise_week3.db` | Built Week 3 SQLite database with 225 loans, views, and the member index |

### Build and run in DB Browser for SQLite

1. Create a new database named `shelfwise_week3.db` so the Week 2 `shelfwise.db` remains intact.
2. Run `schema.sql`, then `seed.sql`, then `seed_week3.sql` in that database. The loan count should be 225.
3. Run `queries_week3.sql`. It creates `overdue_loans`, `member_activity`, and `idx_loans_member_id`, and runs both versions of the query plan.
4. To compare the plans clearly, run the first `EXPLAIN QUERY PLAN` statement before the `CREATE INDEX` statement; it should show a table scan. Then create the index and run the second plan; it should show an indexed search on `member_id`.

### Week 3 query notes

- The three subquery examples find members above the average loan count, books above the average loan count, and members with overdue active loans.
- The CTE rewrites the member-count comparison. The named `member_loan_counts` result makes the intermediate totals easier to inspect and reuse.
- `overdue_loans` contains unreturned loans whose due date has passed. `member_activity` summarizes total loans, active loans, and late returns for every member.
- An index is not worthwhile on a tiny table or a column rarely used for filtering: it can add storage and slow inserts/updates without saving enough read time. Indexes are most useful when queries repeatedly filter or join on a column and the table is large enough for the lookup savings to matter.

The sample dates are fixed in 2026 so the generated records and query-plan exercise are reproducible. The overdue view uses SQLite's current date when queried, so its rows will change over time.

### Verification results

The Week 3 build contains 225 loans, both views, and `idx_loans_member_id`. The member-filter query plan changed from `SCAN loans` before the index to `SEARCH loans USING INDEX idx_loans_member_id (member_id=?)` after it. The CTE and subquery versions returned the same five above-average members, and `PRAGMA foreign_key_check` returned no violations. At the time the database was built, `overdue_loans` returned 48 rows and `member_activity` returned all 10 members.


## Week 4: Library Insights Report

Week 4 answers 10 librarian questions using the existing Week 3 schema and records. The report uses the Week 3 database copy and fixes the overdue calculation date at 2026-12-09 for reproducible results.

### Deliverables

| File | Purpose |
| --- | --- |
| report.sql | Ten report queries using the existing books, authors, members, and loans tables |
| REPORT.md | Executed result tables and one-line insights for each question |
| ER_Diagram.svg | Diagram matching the repository schema |
| shelfwise_week4.db | Copy of shelfwise_week3.db; the Week 3 source database is preserved |
| DEMO_SCRIPT.md | 60-second demo outline |

### Run Week 4

Open shelfwise_week4.db in DB Browser for SQLite, then open report.sql in Execute SQL and run the numbered queries. The database can be rebuilt from schema.sql, seed.sql, and seed_week3.sql as described above. The report date is 2026-12-09; update the date in the overdue queries when refreshing the report.
