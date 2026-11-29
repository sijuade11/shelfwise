PRAGMA foreign_keys = ON;

-- 1. Which member borrowed which book, and when?
SELECT l.loan_id, m.full_name, b.title, l.borrowed_on, l.due_on, l.returned_on
FROM loans AS l
INNER JOIN members AS m ON m.member_id = l.member_id
INNER JOIN books AS b ON b.book_id = l.book_id
ORDER BY l.loan_id;

-- 2. Which books were written by each author?
SELECT b.title, a.author_name, b.published_year
FROM books AS b
INNER JOIN authors AS a ON a.author_id = b.author_id
ORDER BY a.author_name, b.title;

-- 3. What is each member's borrowing history?
SELECT m.full_name, l.loan_id, l.borrowed_on, l.returned_on
FROM members AS m
INNER JOIN loans AS l ON l.member_id = m.member_id
ORDER BY m.full_name, l.borrowed_on;

-- 4. Which members borrowed each book?
SELECT b.title, m.full_name, l.borrowed_on
FROM books AS b
INNER JOIN loans AS l ON l.book_id = b.book_id
INNER JOIN members AS m ON m.member_id = l.member_id
ORDER BY b.title, l.borrowed_on;

-- 5. Which books have never been borrowed? LEFT JOIN keeps unmatched books.
SELECT b.book_id, b.title
FROM books AS b
LEFT JOIN loans AS l ON l.book_id = b.book_id
WHERE l.loan_id IS NULL
ORDER BY b.title;

-- 6. How many books are listed for each author?
SELECT a.author_name, COUNT(b.book_id) AS book_count
FROM authors AS a
LEFT JOIN books AS b ON b.author_id = a.author_id
GROUP BY a.author_id, a.author_name
ORDER BY book_count DESC, a.author_name;

-- 7. How many books are there in each genre?
SELECT COALESCE(genre, 'Unspecified') AS genre, COUNT(*) AS book_count
FROM books
GROUP BY genre
ORDER BY book_count DESC, genre;

-- 8. How many loans were made in each month?
SELECT strftime('%Y-%m', borrowed_on) AS loan_month, COUNT(*) AS loan_count
FROM loans
GROUP BY strftime('%Y-%m', borrowed_on)
ORDER BY loan_month;

-- 9. Which members have borrowed more than 3 times? HAVING filters groups.
SELECT m.member_id, m.full_name, COUNT(l.loan_id) AS loan_count
FROM members AS m
LEFT JOIN loans AS l ON l.member_id = m.member_id
GROUP BY m.member_id, m.full_name
HAVING COUNT(l.loan_id) > 3
ORDER BY loan_count DESC, m.full_name;
