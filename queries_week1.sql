-- 1. Which books are in the library, in title order?
SELECT book_id, title, author
FROM books
ORDER BY title, book_id;

-- 2. Which books were published before 1980?
SELECT book_id, title, published_year
FROM books
WHERE published_year < 1980
ORDER BY published_year, book_id;

-- 3. Which five books have the most available copies?
SELECT book_id, title, available_copies
FROM books
ORDER BY available_copies DESC, book_id
LIMIT 5;

-- 4. Which books were written by Chinua Achebe?
SELECT book_id, title, author
FROM books
WHERE author LIKE 'Chinua Achebe%'
ORDER BY published_year, book_id;

-- 5. Which members have no email address?
SELECT member_id, full_name, email
FROM members
WHERE email IS NULL
ORDER BY member_id;

-- 6. Who are the three most recent members?
SELECT member_id, full_name, joined_on
FROM members
ORDER BY joined_on DESC, member_id
LIMIT 3;

-- 7. Which loans were returned after the due date?
SELECT loan_id, borrower_name, book_title, due_on, returned_on
FROM loans
WHERE returned_on > due_on
ORDER BY returned_on, loan_id;

-- 8. What are the five most recent loans?
SELECT loan_id, member_id, book_id, borrower_name, book_title, borrowed_on
FROM loans
ORDER BY borrowed_on DESC, loan_id DESC
LIMIT 5;
