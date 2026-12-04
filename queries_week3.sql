-- ShelfWise Week 3: Subqueries, CTEs, views, and index/query-plan practice.
-- Run schema.sql, seed.sql, and seed_week3.sql first.
PRAGMA foreign_keys = ON;

-- 1) Subquery: members whose loan count is above the average member loan count.
SELECT m.member_id, m.full_name, COUNT(l.loan_id) AS loan_count
FROM members AS m
LEFT JOIN loans AS l ON l.member_id = m.member_id
GROUP BY m.member_id, m.full_name
HAVING COUNT(l.loan_id) > (
    SELECT AVG(member_loan_count)
    FROM (
        SELECT COUNT(*) AS member_loan_count
        FROM loans
        GROUP BY member_id
    ) AS member_counts
)
ORDER BY loan_count DESC, m.full_name;

-- 2) Subquery: books borrowed more often than the average number of loans per book.
SELECT b.book_id, b.title, COUNT(l.loan_id) AS loan_count
FROM books AS b
JOIN loans AS l ON l.book_id = b.book_id
GROUP BY b.book_id, b.title
HAVING COUNT(l.loan_id) > (
    SELECT AVG(book_loan_count)
    FROM (
        SELECT COUNT(*) AS book_loan_count
        FROM loans
        GROUP BY book_id
    ) AS book_counts
)
ORDER BY loan_count DESC, b.title;

-- 3) Subquery: members with at least one currently overdue, unreturned loan.
SELECT m.member_id, m.full_name
FROM members AS m
WHERE EXISTS (
    SELECT 1
    FROM loans AS l
    WHERE l.member_id = m.member_id
      AND l.returned_on IS NULL
      AND l.due_on < date('now')
)
ORDER BY m.full_name;

-- CTE rewrite of Query 1: the named intermediate result is easier to follow.
WITH member_loan_counts AS (
    SELECT m.member_id, m.full_name, COUNT(l.loan_id) AS loan_count
    FROM members AS m
    LEFT JOIN loans AS l ON l.member_id = m.member_id
    GROUP BY m.member_id, m.full_name
), average_loan_count AS (
    SELECT AVG(loan_count) AS average_count
    FROM member_loan_counts
)
SELECT c.member_id, c.full_name, c.loan_count
FROM member_loan_counts AS c
CROSS JOIN average_loan_count AS a
WHERE c.loan_count > a.average_count
ORDER BY c.loan_count DESC, c.full_name;

-- Create/recreate the required views.
DROP VIEW IF EXISTS overdue_loans;
CREATE VIEW overdue_loans AS
SELECT l.loan_id, m.member_id, m.full_name, b.book_id, b.title,
       l.borrowed_on, l.due_on,
       CAST(julianday(date('now')) - julianday(l.due_on) AS INTEGER) AS days_overdue
FROM loans AS l
JOIN members AS m ON m.member_id = l.member_id
JOIN books AS b ON b.book_id = l.book_id
WHERE l.returned_on IS NULL
  AND l.due_on < date('now');

DROP VIEW IF EXISTS member_activity;
CREATE VIEW member_activity AS
SELECT m.member_id, m.full_name,
       COUNT(l.loan_id) AS total_loans,
       SUM(CASE WHEN l.loan_id IS NOT NULL AND l.returned_on IS NULL THEN 1 ELSE 0 END) AS active_loans,
       SUM(CASE WHEN l.returned_on IS NOT NULL
                     AND l.returned_on > l.due_on THEN 1 ELSE 0 END) AS late_returns
FROM members AS m
LEFT JOIN loans AS l ON l.member_id = m.member_id
GROUP BY m.member_id, m.full_name;

-- Query each view like a table.
SELECT loan_id, full_name, title, due_on, days_overdue
FROM overdue_loans
ORDER BY days_overdue DESC, full_name;

SELECT member_id, full_name, total_loans, active_loans, late_returns
FROM member_activity
ORDER BY total_loans DESC, full_name;

-- 4) Query plan before adding the index. Expected detail includes SCAN loans.
-- Drop it first so the before/after comparison also works when this file is rerun.
DROP INDEX IF EXISTS idx_loans_member_id;
EXPLAIN QUERY PLAN
SELECT loan_id, member_id, borrowed_on
FROM loans
WHERE member_id = 3;

-- Add the requested index, then rerun the identical query plan.
CREATE INDEX IF NOT EXISTS idx_loans_member_id ON loans(member_id);

-- Expected detail now includes SEARCH loans USING INDEX idx_loans_member_id.
EXPLAIN QUERY PLAN
SELECT loan_id, member_id, borrowed_on
FROM loans
WHERE member_id = 3;

-- Final row count and integrity check.
SELECT COUNT(*) AS total_loans FROM loans;
PRAGMA foreign_key_check;
