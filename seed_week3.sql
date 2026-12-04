-- ShelfWise Week 3: add 200 deterministic sample loans to the Week 2 database.
-- Run schema.sql and seed.sql first. This preserves the original 25 Week 2 loans.
PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

WITH RECURSIVE generated_loans(n) AS (
    SELECT 1
    UNION ALL
    SELECT n + 1 FROM generated_loans WHERE n < 200
)
INSERT INTO loans (loan_id, member_id, book_id, borrowed_on, due_on, returned_on)
SELECT
    (SELECT COALESCE(MAX(loan_id), 0) FROM loans) + n,
    ((n - 1) % 10) + 1,
    ((n * 7 - 1) % 20) + 1,
    date('2026-07-01', printf('+%d days', (n * 3) % 150)),
    date('2026-07-01', printf('+%d days', (n * 3) % 150 + 14)),
    CASE
        WHEN n % 4 = 0 THEN NULL
        ELSE date('2026-07-01', printf('+%d days', (n * 3) % 150 + 10 + (n % 9)))
    END
FROM generated_loans;

COMMIT;

-- Expected total after running once against the supplied Week 2 seed: 225 loans.
SELECT COUNT(*) AS total_loans FROM loans;
