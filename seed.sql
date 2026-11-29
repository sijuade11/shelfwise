-- Week 2 seed data generated from the saved Week 1 ShelfWise database.

-- Repeated author/member/book labels are no longer stored in loans.

PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

INSERT INTO authors (author_id, author_name) VALUES
(1, 'Ayobami Adebayo'),
(2, 'Ben Okri'),
(3, 'Buchi Emecheta'),
(4, 'Charlotte Bronte'),
(5, 'Chimamanda Ngozi Adichie'),
(6, 'Chinua Achebe'),
(7, 'Frank Herbert'),
(8, 'Harper Lee'),
(9, 'Jane Austen'),
(10, 'Mary Shelley'),
(11, 'Maya Angelou'),
(12, 'N. K. Jemisin'),
(13, 'Octavia E. Butler'),
(14, 'Toni Morrison'),
(15, 'Yaa Gyasi');

INSERT INTO books (book_id, title, author_id, genre, published_year, available_copies) VALUES
(1, 'Things Fall Apart', 6, 'Fiction', 1958, 8),
(2, 'No Longer at Ease', 6, 'Fiction', 1960, 5),
(3, 'Arrow of God', 6, 'Fiction', 1964, 4),
(4, 'Purple Hibiscus', 5, 'Fiction', 2003, 6),
(5, 'Half of a Yellow Sun', 5, 'Historical Fiction', 2006, 7),
(6, 'Americanah', 5, 'Fiction', 2013, 5),
(7, 'Stay with Me', 1, 'Fiction', 2017, 4),
(8, 'The Joys of Motherhood', 3, 'Fiction', 1979, 3),
(9, 'The Famished Road', 2, 'Fiction', 1991, 4),
(10, 'Homegoing', 15, 'Historical Fiction', 2016, 6),
(11, 'The Fifth Season', 12, 'Fantasy', 2015, 5),
(12, 'Kindred', 13, 'Science Fiction', 1979, 4),
(13, 'Dune', 7, 'Science Fiction', 1965, 7),
(14, 'Frankenstein', 10, 'Gothic Fiction', 1818, 5),
(15, 'Pride and Prejudice', 9, 'Fiction', 1813, 6),
(16, 'Jane Eyre', 4, 'Fiction', 1847, 4),
(17, 'To Kill a Mockingbird', 8, 'Fiction', 1960, 6),
(18, 'Beloved', 14, 'Fiction', 1987, 5),
(19, 'The Bluest Eye', 14, 'Fiction', 1970, 3),
(20, 'I Know Why the Caged Bird Sings', 11, 'Memoir', 1969, 4);

INSERT INTO members (member_id, full_name, email, joined_on) VALUES
(1, 'Ada Okafor', 'ada@example.com', '2026-09-07'),
(2, 'Tunde Adeyemi', 'tunde@example.com', '2026-09-10'),
(3, 'Amaka Nwosu', 'amaka@example.com', '2026-09-12'),
(4, 'Ibrahim Bello', 'ibrahim@example.com', '2026-09-15'),
(5, 'Aisha Yusuf', 'aisha@example.com', '2026-09-18'),
(6, 'Chidi Eze', 'chidi@example.com', '2026-09-21'),
(7, 'Ngozi Obi', NULL, '2026-09-23'),
(8, 'Kemi Balogun', 'kemi@example.com', '2026-09-26'),
(9, 'Emeka Umeh', NULL, '2026-10-02'),
(10, 'Fatima Musa', 'fatima@example.com', '2026-10-05');

INSERT INTO loans (loan_id, member_id, book_id, borrowed_on, due_on, returned_on) VALUES
(1, 1, 1, '2026-10-01', '2026-10-15', '2026-10-12'),
(2, 2, 4, '2026-10-03', '2026-10-17', '2026-10-17'),
(3, 3, 7, '2026-10-08', '2026-10-22', '2026-10-24'),
(4, 4, 12, '2026-10-11', '2026-10-25', '2026-10-21'),
(5, 5, 9, '2026-10-15', '2026-10-29', '2026-10-28'),
(6, 6, 18, '2026-11-01', '2026-11-15', '2026-11-18'),
(7, 7, 2, '2026-11-04', '2026-11-18', '2026-11-19'),
(8, 8, 15, '2026-11-09', '2026-11-23', '2026-11-16'),
(9, 9, 20, '2026-11-12', '2026-11-26', '2026-11-19'),
(10, 10, 5, '2026-11-17', '2026-12-01', '2026-11-20'),
(11, 1, 3, '2026-10-06', '2026-10-20', '2026-10-22'),
(12, 2, 6, '2026-10-07', '2026-10-21', '2026-10-15'),
(13, 3, 8, '2026-10-08', '2026-10-22', '2026-10-16'),
(14, 4, 10, '2026-10-09', '2026-10-23', '2026-10-17'),
(15, 5, 11, '2026-10-10', '2026-10-24', '2026-10-26'),
(16, 6, 13, '2026-10-11', '2026-10-25', '2026-10-19'),
(17, 7, 14, '2026-10-12', '2026-10-26', '2026-10-20'),
(18, 8, 16, '2026-10-13', '2026-10-27', '2026-10-21'),
(19, 9, 17, '2026-10-14', '2026-10-28', '2026-10-30'),
(20, 10, 19, '2026-10-15', '2026-10-29', '2026-10-23'),
(21, 1, 4, '2026-10-16', '2026-10-30', '2026-10-24'),
(22, 2, 7, '2026-10-17', '2026-10-31', '2026-10-25'),
(23, 3, 12, '2026-10-18', '2026-11-01', '2026-11-03'),
(24, 4, 9, '2026-10-19', '2026-11-02', '2026-10-27'),
(25, 5, 20, '2026-10-20', '2026-11-03', '2026-10-28');

COMMIT;

