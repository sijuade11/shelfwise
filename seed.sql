INSERT INTO books (book_id, title, author, genre, published_year, available_copies)
VALUES
    (1, 'Things Fall Apart', 'Chinua Achebe', 'Fiction', 1958, 8),
    (2, 'No Longer at Ease', 'Chinua Achebe', 'Fiction', 1960, 5),
    (3, 'Arrow of God', 'Chinua Achebe', 'Fiction', 1964, 4),
    (4, 'Purple Hibiscus', 'Chimamanda Ngozi Adichie', 'Fiction', 2003, 6),
    (5, 'Half of a Yellow Sun', 'Chimamanda Ngozi Adichie', 'Historical Fiction', 2006, 7),
    (6, 'Americanah', 'Chimamanda Ngozi Adichie', 'Fiction', 2013, 5),
    (7, 'Stay with Me', 'Ayobami Adebayo', 'Fiction', 2017, 4),
    (8, 'The Joys of Motherhood', 'Buchi Emecheta', 'Fiction', 1979, 3),
    (9, 'The Famished Road', 'Ben Okri', 'Fiction', 1991, 4),
    (10, 'Homegoing', 'Yaa Gyasi', 'Historical Fiction', 2016, 6),
    (11, 'The Fifth Season', 'N. K. Jemisin', 'Fantasy', 2015, 5),
    (12, 'Kindred', 'Octavia E. Butler', 'Science Fiction', 1979, 4),
    (13, 'Dune', 'Frank Herbert', 'Science Fiction', 1965, 7),
    (14, 'Frankenstein', 'Mary Shelley', 'Gothic Fiction', 1818, 5),
    (15, 'Pride and Prejudice', 'Jane Austen', 'Fiction', 1813, 6),
    (16, 'Jane Eyre', 'Charlotte Bronte', 'Fiction', 1847, 4),
    (17, 'To Kill a Mockingbird', 'Harper Lee', 'Fiction', 1960, 6),
    (18, 'Beloved', 'Toni Morrison', 'Fiction', 1987, 5),
    (19, 'The Bluest Eye', 'Toni Morrison', 'Fiction', 1970, 3),
    (20, 'I Know Why the Caged Bird Sings', 'Maya Angelou', 'Memoir', 1969, 4)
ON CONFLICT(book_id) DO NOTHING;

INSERT INTO members (member_id, full_name, email, joined_on)
VALUES
    (1, 'Ada Okafor', 'ada@example.com', '2026-09-07'),
    (2, 'Tunde Adeyemi', 'tunde@example.com', '2026-09-10'),
    (3, 'Amaka Nwosu', 'amaka@example.com', '2026-09-12'),
    (4, 'Ibrahim Bello', 'ibrahim@example.com', '2026-09-15'),
    (5, 'Aisha Yusuf', 'aisha@example.com', '2026-09-18'),
    (6, 'Chidi Eze', 'chidi@example.com', '2026-09-21'),
    (8, 'Kemi Balogun', 'kemi@example.com', '2026-09-26'),
    (10, 'Fatima Musa', 'fatima@example.com', '2026-10-05')
ON CONFLICT(member_id) DO NOTHING;

-- Email is optional.
INSERT INTO members (member_id, full_name, joined_on)
VALUES
    (7, 'Ngozi Obi', '2026-09-23'),
    (9, 'Emeka Umeh', '2026-10-02')
ON CONFLICT(member_id) DO NOTHING;

INSERT INTO loans (loan_id, member_id, book_id, borrower_name, book_title, borrowed_on, due_on, returned_on)
VALUES
    (1, 1, 1, 'Ada Okafor', 'Things Fall Apart', '2026-10-01', '2026-10-15', '2026-10-12'),
    (2, 2, 4, 'Tunde Adeyemi', 'Purple Hibiscus', '2026-10-03', '2026-10-17', '2026-10-17'),
    (3, 3, 7, 'Amaka Nwosu', 'Stay with Me', '2026-10-08', '2026-10-22', '2026-10-24'),
    (4, 4, 12, 'Ibrahim Bello', 'Kindred', '2026-10-11', '2026-10-25', '2026-10-21'),
    (5, 5, 9, 'Aisha Yusuf', 'The Famished Road', '2026-10-15', '2026-10-29', '2026-10-28'),
    (6, 6, 18, 'Chidi Eze', 'Beloved', '2026-11-01', '2026-11-15', '2026-11-18'),
    (7, 7, 2, 'Ngozi Obi', 'No Longer at Ease', '2026-11-04', '2026-11-18', '2026-11-19'),
    (8, 8, 15, 'Kemi Balogun', 'Pride and Prejudice', '2026-11-09', '2026-11-23', '2026-11-16'),
    (9, 9, 20, 'Emeka Umeh', 'I Know Why the Caged Bird Sings', '2026-11-12', '2026-11-26', '2026-11-19'),
    (10, 10, 5, 'Fatima Musa', 'Half of a Yellow Sun', '2026-11-17', '2026-12-01', '2026-11-20'),
    (11, 1, 3, 'Ada Okafor', 'Arrow of God', '2026-10-06', '2026-10-20', '2026-10-22'),
    (12, 2, 6, 'Tunde Adeyemi', 'Americanah', '2026-10-07', '2026-10-21', '2026-10-15'),
    (13, 3, 8, 'Amaka Nwosu', 'The Joys of Motherhood', '2026-10-08', '2026-10-22', '2026-10-16'),
    (14, 4, 10, 'Ibrahim Bello', 'Homegoing', '2026-10-09', '2026-10-23', '2026-10-17'),
    (15, 5, 11, 'Aisha Yusuf', 'The Fifth Season', '2026-10-10', '2026-10-24', '2026-10-26'),
    (16, 6, 13, 'Chidi Eze', 'Dune', '2026-10-11', '2026-10-25', '2026-10-19'),
    (17, 7, 14, 'Ngozi Obi', 'Frankenstein', '2026-10-12', '2026-10-26', '2026-10-20'),
    (18, 8, 16, 'Kemi Balogun', 'Jane Eyre', '2026-10-13', '2026-10-27', '2026-10-21'),
    (19, 9, 17, 'Emeka Umeh', 'To Kill a Mockingbird', '2026-10-14', '2026-10-28', '2026-10-30'),
    (20, 10, 19, 'Fatima Musa', 'The Bluest Eye', '2026-10-15', '2026-10-29', '2026-10-23'),
    (21, 1, 4, 'Ada Okafor', 'Purple Hibiscus', '2026-10-16', '2026-10-30', '2026-10-24'),
    (22, 2, 7, 'Tunde Adeyemi', 'Stay with Me', '2026-10-17', '2026-10-31', '2026-10-25'),
    (23, 3, 12, 'Amaka Nwosu', 'Kindred', '2026-10-18', '2026-11-01', '2026-11-03'),
    (24, 4, 9, 'Ibrahim Bello', 'The Famished Road', '2026-10-19', '2026-11-02', '2026-10-27'),
    (25, 5, 20, 'Aisha Yusuf', 'I Know Why the Caged Bird Sings', '2026-10-20', '2026-11-03', '2026-10-28')
ON CONFLICT(loan_id) DO NOTHING;
