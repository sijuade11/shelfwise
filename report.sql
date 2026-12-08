-- ShelfWise Week 4: Library Insights Report
-- Runs against the existing Week 3 schema and actual saved project records.
-- Fixed report date: 2026-12-09; update this date in overdue questions when refreshing.
PRAGMA foreign_keys = ON;

-- 1. Which month had the most loans?
SELECT strftime('%Y-%m', borrowed_on) AS month, COUNT(*) AS loans
FROM loans GROUP BY month ORDER BY loans DESC, month LIMIT 1;

-- 2. Which books were borrowed most often?
SELECT b.title, a.author_name, COUNT(l.loan_id) AS loan_count
FROM books b JOIN authors a ON a.author_id=b.author_id JOIN loans l ON l.book_id=b.book_id
GROUP BY b.book_id, b.title, a.author_name ORDER BY loan_count DESC, b.title LIMIT 5;

-- 3. Which books have the fewest recorded loans?
SELECT b.title, b.genre, COUNT(l.loan_id) AS loan_count
FROM books b LEFT JOIN loans l ON l.book_id=b.book_id
GROUP BY b.book_id, b.title, b.genre ORDER BY loan_count, b.title LIMIT 5;

-- 4. How does circulation vary by genre?
SELECT COALESCE(b.genre,'Unclassified') AS genre, COUNT(l.loan_id) AS loan_count, COUNT(DISTINCT b.book_id) AS titles
FROM books b LEFT JOIN loans l ON l.book_id=b.book_id
GROUP BY COALESCE(b.genre,'Unclassified') ORDER BY loan_count DESC, genre;

-- 5. Which members have the most overdue books?
SELECT m.full_name, COUNT(*) AS overdue_loans, MAX(CAST(julianday('2026-12-09')-julianday(l.due_on) AS INTEGER)) AS longest_overdue_days
FROM loans l JOIN members m ON m.member_id=l.member_id
WHERE l.returned_on IS NULL AND l.due_on<'2026-12-09'
GROUP BY m.member_id,m.full_name ORDER BY overdue_loans DESC,longest_overdue_days DESC,m.full_name LIMIT 5;

-- 6. What is the current overdue-loan position?
SELECT COUNT(*) AS overdue_loans, COALESCE(MAX(CAST(julianday('2026-12-09')-julianday(due_on) AS INTEGER)),0) AS oldest_days_overdue, COALESCE(ROUND(AVG(julianday('2026-12-09')-julianday(due_on)),1),0) AS average_days_overdue
FROM loans WHERE returned_on IS NULL AND due_on<'2026-12-09';

-- 7. What share of returned loans were late?
SELECT COUNT(*) AS returned_loans, SUM(CASE WHEN returned_on>due_on THEN 1 ELSE 0 END) AS late_returns, ROUND(100.0*SUM(CASE WHEN returned_on>due_on THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),1) AS late_return_pct, SUM(CASE WHEN returned_on<=due_on THEN 1 ELSE 0 END) AS on_time_or_early
FROM loans WHERE returned_on IS NOT NULL;

-- 8. How quickly are books returned, by genre?
SELECT COALESCE(b.genre,'Unclassified') AS genre, ROUND(AVG(julianday(l.returned_on)-julianday(l.borrowed_on)),1) AS average_days_to_return, COUNT(*) AS returned_loans
FROM loans l JOIN books b ON b.book_id=l.book_id WHERE l.returned_on IS NOT NULL
GROUP BY COALESCE(b.genre,'Unclassified') ORDER BY average_days_to_return DESC, genre;

-- 9. Which books have never been borrowed?
SELECT b.title, a.author_name, b.genre, b.available_copies
FROM books b JOIN authors a ON a.author_id=b.author_id LEFT JOIN loans l ON l.book_id=b.book_id
WHERE l.loan_id IS NULL ORDER BY b.title;

-- 10. Which members are most active, and how many late returns do they have?
SELECT m.full_name, COUNT(l.loan_id) AS total_loans, SUM(CASE WHEN l.loan_id IS NOT NULL AND l.returned_on IS NULL THEN 1 ELSE 0 END) AS open_loans, SUM(CASE WHEN l.returned_on>l.due_on THEN 1 ELSE 0 END) AS late_returns
FROM members m LEFT JOIN loans l ON l.member_id=m.member_id
GROUP BY m.member_id,m.full_name ORDER BY total_loans DESC,m.full_name LIMIT 5;
