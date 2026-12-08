# ShelfWise — Week 4 Library Insights Report

**As of:** 2026-12-09  
**Source:** copied Week 3 database from the existing sijuade11/shelfwise repository.  
**Database totals:** 20 books, 10 members, 225 loans, 15 authors.

> The report uses your repository's saved Week 3 database, including its deterministic sample loans. Overdue questions use the fixed date 2026-12-09 so the results are reproducible.

## 1. Which month had the most loans?

**SQL**

```sql
SELECT strftime('%Y-%m', borrowed_on) AS month, COUNT(*) AS loans
FROM loans GROUP BY month ORDER BY loans DESC, month LIMIT 1;
```

**Results**

| month | loans |
| --- | --- |
| 2026-10 | 60 |

**Insight:** 2026-10 had the highest recorded demand, with 60 loans.

## 2. Which books were borrowed most often?

**SQL**

```sql
SELECT b.title, a.author_name, COUNT(l.loan_id) AS loan_count
FROM books b JOIN authors a ON a.author_id=b.author_id JOIN loans l ON l.book_id=b.book_id
GROUP BY b.book_id, b.title, a.author_name ORDER BY loan_count DESC, b.title LIMIT 5;
```

**Results**

| title | author_name | loan_count |
| --- | --- | --- |
| I Know Why the Caged Bird Sings | Maya Angelou | 12 |
| Kindred | Octavia E. Butler | 12 |
| Purple Hibiscus | Chimamanda Ngozi Adichie | 12 |
| Stay with Me | Ayobami Adebayo | 12 |
| The Famished Road | Ben Okri | 12 |

**Insight:** 5 titles tie for most loans (12 each), so demand is shared across the leaders.

## 3. Which books have the fewest recorded loans?

**SQL**

```sql
SELECT b.title, b.genre, COUNT(l.loan_id) AS loan_count
FROM books b LEFT JOIN loans l ON l.book_id=b.book_id
GROUP BY b.book_id, b.title, b.genre ORDER BY loan_count, b.title LIMIT 5;
```

**Results**

| title | genre | loan_count |
| --- | --- | --- |
| Americanah | Fiction | 11 |
| Arrow of God | Fiction | 11 |
| Beloved | Fiction | 11 |
| Dune | Science Fiction | 11 |
| Frankenstein | Gothic Fiction | 11 |

**Insight:** The five titles shown are tied for the fewest loans (11 each); consider promotion or checking catalog visibility.

## 4. How does circulation vary by genre?

**SQL**

```sql
SELECT COALESCE(b.genre,'Unclassified') AS genre, COUNT(l.loan_id) AS loan_count, COUNT(DISTINCT b.book_id) AS titles
FROM books b LEFT JOIN loans l ON l.book_id=b.book_id
GROUP BY COALESCE(b.genre,'Unclassified') ORDER BY loan_count DESC, genre;
```

**Results**

| genre | loan_count | titles |
| --- | --- | --- |
| Fiction | 146 | 13 |
| Science Fiction | 23 | 2 |
| Historical Fiction | 22 | 2 |
| Memoir | 12 | 1 |
| Fantasy | 11 | 1 |
| Gothic Fiction | 11 | 1 |

**Insight:** Fiction has the most circulation (146 loans across 13 titles).

## 5. Which members have the most overdue books?

**SQL**

```sql
SELECT m.full_name, COUNT(*) AS overdue_loans, MAX(CAST(julianday('2026-12-09')-julianday(l.due_on) AS INTEGER)) AS longest_overdue_days
FROM loans l JOIN members m ON m.member_id=l.member_id
WHERE l.returned_on IS NULL AND l.due_on<'2026-12-09'
GROUP BY m.member_id,m.full_name ORDER BY overdue_loans DESC,longest_overdue_days DESC,m.full_name LIMIT 5;
```

**Results**

| full_name | overdue_loans | longest_overdue_days |
| --- | --- | --- |
| Fatima Musa | 10 | 147 |
| Tunde Adeyemi | 10 | 141 |
| Ibrahim Bello | 10 | 135 |
| Chidi Eze | 10 | 129 |
| Kemi Balogun | 10 | 123 |

**Insight:** 5 members tie at 10 overdue loans; follow up with all of them, starting with the longest overdue.

## 6. What is the current overdue-loan position?

**SQL**

```sql
SELECT COUNT(*) AS overdue_loans, COALESCE(MAX(CAST(julianday('2026-12-09')-julianday(due_on) AS INTEGER)),0) AS oldest_days_overdue, COALESCE(ROUND(AVG(julianday('2026-12-09')-julianday(due_on)),1),0) AS average_days_overdue
FROM loans WHERE returned_on IS NULL AND due_on<'2026-12-09';
```

**Results**

| overdue_loans | oldest_days_overdue | average_days_overdue |
| --- | --- | --- |
| 50 | 147 | 75 |

**Insight:** 50 loans are overdue as of 2026-12-09; the average overdue period is 75 days.

## 7. What share of returned loans were late?

**SQL**

```sql
SELECT COUNT(*) AS returned_loans, SUM(CASE WHEN returned_on>due_on THEN 1 ELSE 0 END) AS late_returns, ROUND(100.0*SUM(CASE WHEN returned_on>due_on THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),1) AS late_return_pct, SUM(CASE WHEN returned_on<=due_on THEN 1 ELSE 0 END) AS on_time_or_early
FROM loans WHERE returned_on IS NOT NULL;
```

**Results**

| returned_loans | late_returns | late_return_pct | on_time_or_early |
| --- | --- | --- | --- |
| 175 | 73 | 41.7 | 102 |

**Insight:** 41.7% of returned loans were late (73 of 175).

## 8. How quickly are books returned, by genre?

**SQL**

```sql
SELECT COALESCE(b.genre,'Unclassified') AS genre, ROUND(AVG(julianday(l.returned_on)-julianday(l.borrowed_on)),1) AS average_days_to_return, COUNT(*) AS returned_loans
FROM loans l JOIN books b ON b.book_id=l.book_id WHERE l.returned_on IS NOT NULL
GROUP BY COALESCE(b.genre,'Unclassified') ORDER BY average_days_to_return DESC, genre;
```

**Results**

| genre | average_days_to_return | returned_loans |
| --- | --- | --- |
| Fantasy | 14.2 | 11 |
| Fiction | 13.6 | 116 |
| Gothic Fiction | 13.3 | 11 |
| Historical Fiction | 13.2 | 22 |
| Science Fiction | 13.2 | 13 |
| Memoir | 7.5 | 2 |

**Insight:** Fantasy has the longest average return time (14.2 days); check whether borrowing periods or demand differ for that genre.

## 9. Which books have never been borrowed?

**SQL**

```sql
SELECT b.title, a.author_name, b.genre, b.available_copies
FROM books b JOIN authors a ON a.author_id=b.author_id LEFT JOIN loans l ON l.book_id=b.book_id
WHERE l.loan_id IS NULL ORDER BY b.title;
```

**Results**

*(No rows returned.)*

**Insight:** Every title in the catalogue has at least one recorded loan.

## 10. Which members are most active, and how many late returns do they have?

**SQL**

```sql
SELECT m.full_name, COUNT(l.loan_id) AS total_loans, SUM(CASE WHEN l.loan_id IS NOT NULL AND l.returned_on IS NULL THEN 1 ELSE 0 END) AS open_loans, SUM(CASE WHEN l.returned_on>l.due_on THEN 1 ELSE 0 END) AS late_returns
FROM members m LEFT JOIN loans l ON l.member_id=m.member_id
GROUP BY m.member_id,m.full_name ORDER BY total_loans DESC,m.full_name LIMIT 5;
```

**Results**

| full_name | total_loans | open_loans | late_returns |
| --- | --- | --- | --- |
| Ada Okafor | 23 | 0 | 9 |
| Aisha Yusuf | 23 | 0 | 11 |
| Amaka Nwosu | 23 | 0 | 10 |
| Ibrahim Bello | 23 | 10 | 5 |
| Tunde Adeyemi | 23 | 10 | 4 |

**Insight:** 5 members tie for the highest loan count (23); use late-return counts alongside activity when planning reminders.

## Recommendations

- Promote titles with the lowest circulation and check whether members can find them in the catalogue.
- Prioritize reminders for members with overdue items, starting with those with more than one overdue loan.
- Compare late-return rates and average time-to-return by genre before adjusting borrowing periods.
