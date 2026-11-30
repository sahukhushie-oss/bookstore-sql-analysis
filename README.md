# bookstore-sql-analysis
SQL analysis of a bookstore dataset (Books, Customers, Orders): 22 business questions plus extra insights, using MySQL
# Bookstore SQL Analysis

SQL analysis of a bookstore dataset (books, customers, orders): 22 business questions plus extra insights, written in MySQL.

## Dataset
Three CSV files in `data/`. The data is synthetic (generated titles, names and cities), so patterns are weak and small differences are probably noise.

| Table | Rows | Key columns |
|---|---|---|
| books | 500 | Book_ID, Title, Author, Genre, Price, Stock |
| customers | 500 | Customer_ID, Name, City, Country |
| orders | 500 | Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount |

Orders run from 2022-12-09 to 2024-12-07. Each order row holds one book.

![ERD](erd.png)

Customers and books each have a one-to-many relationship with orders, linked on `Customer_ID` and `Book_ID`.

## Data quality checks
Checked for null values, duplicate rows, orphan keys in orders, and whether `Total_Amount` equals `Quantity x Price`. No problems found, so no cleaning was needed beyond loading `Order_Date` as a DATE.

## Approach
1. Loaded the CSVs into MySQL and drew the ERD.
2. Solved the 22 mandatory questions, from simple filters up to joins, subqueries, CTEs and window functions.
3. Added extra analysis of my own on stock, sales and customers.

Queries are in `sql/solutions.sql` (22 questions) and `sql/extra_insights.sql`.

**Status:** Q18-Q21 are first drafts that I know have logic errors (they filter or rank single orders instead of totalling per customer) and are being corrected.

## Key insights
- **Oversold books:** 30 books were ordered more than their stock, 233 units short in total. Mystery has the most (7).
- **Dead stock:** 182 books are in stock but were never ordered, holding about 252,494 of 684,644 in stock value (roughly 37%).
- **Repeat buyers:** 139 of 307 customers ordered more than once.
- **Revenue by genre:** Romance is highest (about 13,087) and Fiction lowest (about 7,271). Romance and Mystery are close, so the gap may not mean much.
- **Total revenue:** 75,628.66.

## Challenges and what I learned
- **Ties:** "lowest stock" has five books tied at 0, so `LIMIT 1` would hide four. I filtered on `MIN(Stock)` instead.
- **Definitions matter:** "most frequently ordered" gives three tied books by number of orders but a single winner by quantity. I used order count and said so.
- **Wrong aggregate:** my first Q12 summed `Order_ID` instead of `Quantity`. It ran without error but meant nothing.
- **DISTINCT:** adding a quantity column to Q7 defeated `DISTINCT`, so customers appeared more than once.

## Tools
MySQL, MySQL Workbench, dbdiagram.io, GitHub. I used AI tools to check and debug queries and to help with the extra-insight queries.

## Author
Khushi Sahu
