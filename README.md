# ShelfWise Week 1

ShelfWise is a SQLite database for a small library. It contains 20 books, 10 members, and 25 sample loans.

| Table | What it stores |
| --- | --- |
| `books` | Book ID, title, author, genre, publication year, and available copies |
| `members` | Member ID, full name, optional email, and join date |
| `loans` | Loan ID, member ID, book ID, borrower name, book title, and borrowing, due, and return dates |

## Run in DB Browser for SQLite

1. Open the included `shelfwise.db` to inspect the sample data. To build it from scratch, create an empty database and run `schema.sql`, then `seed.sql` in **Execute SQL**. Click **Write Changes** to save.
2. Open **Browse Data** and select each table from the dropdown. You should see 20 books, 10 members, and 25 loans.
3. Open `queries_week1.sql`. Select and run each query individually to see its result grid. Each query begins with the question it answers and reads from one table.

## Database Structure in DB Browser

![DB Browser for SQLite showing the books, loans, and members tables](tables-db-browser.jpg)
