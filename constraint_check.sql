-- Expected result: FOREIGN KEY constraint failed.
-- Member 9999 does not exist; this row must not be added to loans.
PRAGMA foreign_keys = ON;

INSERT INTO loans (loan_id, member_id, book_id, borrowed_on, due_on, returned_on)
VALUES (999, 9999, 1, '2026-11-28', '2026-12-12', NULL);
