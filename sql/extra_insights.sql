-- Insight 1: books where more units were ordered than were in stock


SELECT b.Book_ID, b.Title, b.Stock, SUM(o.Quantity) AS qty_ordered
FROM books b
JOIN orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID, b.Title, b.Stock
HAVING SUM(o.Quantity) > b.Stock;
-- Expect 30 rows. This is your Q14 pattern, but comparing against Stock.

-- Insight 2: how much money is sitting in books nobody bought


SELECT COUNT(*) AS unsold_books, SUM(Stock * Price) AS dead_stock_value
FROM books
WHERE Stock > 0
  AND Book_ID NOT IN (SELECT Book_ID FROM orders);
-- Expect 182 books, about 252,494. This is your Q22 with a SUM added.

-- Insight 3: revenue by genre (money, not units)


SELECT b.Genre, SUM(o.Total_Amount) AS revenue
FROM books b
JOIN orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Genre
ORDER BY revenue DESC;
-- Expect Romance about 13,087 first and Fiction about 7,271 last. This is your Q12 with revenue instead of quantity.

-- Insight 4: how many buyers came back


SELECT COUNT(DISTINCT Customer_ID) AS total_buyers FROM orders;
-- Expect 307. Your Q14 already gave 139 repeat customers, so 139 of 307 is about 45%.
