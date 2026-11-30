CREATE DATABASE bookstore;
 USE bookstore;

CREATE TABLE Books (
  Book_ID INT PRIMARY KEY, Title VARCHAR(255), Author VARCHAR(100),
  Genre VARCHAR(50), Published_Year INT, Price DECIMAL(6,2), Stock INT);

CREATE TABLE Customers (
  Customer_ID INT PRIMARY KEY, Name VARCHAR(100), Email VARCHAR(150),
  Phone VARCHAR(20), City VARCHAR(100), Country VARCHAR(100));

CREATE TABLE Orders (
  Order_ID INT PRIMARY KEY, Customer_ID INT, Book_ID INT,
  Order_Date DATE, Quantity INT, Total_Amount DECIMAL(8,2),
  FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID),
  FOREIGN KEY (Book_ID) REFERENCES Books(Book_ID));
  
  
 SELECT 
    *
FROM
    Books;
  
SELECT 
    *
FROM
    Customers;
  
SELECT 
    *
FROM
    Orders;
    
    -- import of the datasets is completed 
    
    -- proceeding with the questions 
    
    -- Q1. Retrieve all books in the Fiction genre.
    
   SELECT 
    Book_ID, Title, Genre
FROM
    books
WHERE
    Genre = 'Fiction';
    
   -- 2. Find books published after the year 1950.
   
   SELECT 
    Book_ID, Title, Published_Year
FROM
    books
WHERE
    Published_Year > 1950;
    
    -- 3. List all customers from Canada.
    
SELECT 
    Customer_ID, Name, Country
FROM
    customers
WHERE
    Country = 'Canada';
   
   -- 4. Show orders placed in November 2023.
   
SELECT 
    *
FROM
    orders
WHERE
    Order_Date BETWEEN '2023-11-01' AND '2023-11-30';
    
    --  5. Retrieve the total stock of books available.
    
    SELECT 
    SUM(Stock) AS total_stock
FROM
    books;
    
    -- 6. Find the details of the most expensive book.
    
SELECT 
    *
FROM
    books
WHERE
    price = (SELECT 
            MAX(price)
        FROM
            books);
            
            
-- 7. Show all customers who ordered more than 1 quantity of a book.

SELECT DISTINCT
    c.Customer_ID, c.Name
FROM
    customers c
        JOIN
    orders o ON c.Customer_ID = o.Customer_ID
WHERE
    o.Quantity > 1;
        
-- 8. Retrieve all orders where the total amount exceeds $20.

SELECT 
    *
FROM
    orders
WHERE
    Total_amount > 20;
    
    
    -- 9. List all genres available in the Books table.
    
   SELECT DISTINCT
    Genre
FROM
    books;
    
    
-- 10. 10. Find the book with the lowest stock.

SELECT 
    Book_ID, Title, Stock
FROM
    books
WHERE
    Stock = (SELECT 
            MIN(Stock)
        FROM
            books);
 
    -- 11. Calculate the total revenue generated from all orders.
    
    
    SELECT 
    SUM(Total_Amount) AS Total_revenue
FROM
    orders;
    
    -- 12.12. Retrieve the total number of books sold for each genre
    
  SELECT 
    SUM(o.Quantity) AS total_num_of_books_sold, b.Genre
FROM
    orders o
        JOIN
    books b ON o.Book_ID = b.Book_ID
GROUP BY b.Genre;

-- 13. Find the average price of books in the "Fantasy" genre

SELECT 
    AVG(Price) AS avg_price, Genre
FROM
    books
WHERE
    Genre = 'Fantasy';
    
    -- 14. List customers who have placed at least 2 orders
    
    SELECT 
    o.Customer_ID, c.Name, COUNT(o.Order_ID) AS orders_placed
FROM
    orders o
        JOIN
    customers c ON o.Customer_ID = c.Customer_ID
GROUP BY o.Customer_ID , c.Name
HAVING orders_placed >= 2;


-- 15. Find the most frequently ordered book
-- most frequently ordered = highest number of orders.

SELECT b.Book_ID, b.Title, COUNT(o.Order_ID) AS times_ordered
FROM books b
JOIN orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID, b.Title
HAVING COUNT(o.Order_ID) = (
    SELECT MAX(order_count)
    FROM (SELECT COUNT(*) AS order_count FROM orders GROUP BY Book_ID) t
);
    
    
    -- 16. Show the top 3 most expensive books of the "Fantasy" genre
    
    with cte as  (select Title,
    Price,
    Genre,
    rank() over(partition by Genre order by Price desc) as rnk 
    from books)
    select Title,
    Price
    from cte 
    where Genre = 'Fantasy'
    and rnk <= 3;
    
    -- 17. Retrieve the total quantity of books sold by each author
    
 SELECT 
    b.Author, SUM(o.Quantity) AS total_quantity_sold
FROM
    books b
        JOIN
    orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Author
ORDER BY total_quantity_sold DESC;
    
    
    -- 18. List the cities where customers who spent over $30 are located 
    
    Select distinct c.City 
    from customers c 
    join orders o 
    on o.Customer_ID = c.Customer_ID 
    where o.Total_Amount > 30 
    order by c.City asc;
    
    -- 19. Find the customer who spent the most on orders
    
    SELECT 
    c.Name
FROM
    customers c
        JOIN
    orders o ON o.Customer_ID = c.Customer_ID
WHERE
    o.Total_Amount = (SELECT 
            MAX(Total_Amount)
        FROM
            orders);
            
    --  20. Calculate the stock remaining after fulfilling all orders    
    
  SELECT 
    SUM(b.Stock) - SUM(o.Quantity) AS stock_remaining
FROM
    books b
        JOIN
    orders o ON b.Book_ID = o.Book_ID;
    
    
    
    -- 22. Identify books that have never been ordered but are still available in stock
    
   SELECT 
    b.Title
FROM
    books b
        LEFT JOIN
    orders o ON b.Book_ID = o.Book_ID
WHERE
    o.Order_ID IS NULL AND b.Stock > 0;
    
    
    -- 21. Find the most valuable customer in each city Based on total money spent Show ties if any
    
   with val as  (select  c.Name,
   c.City,
    rank() over(partition by c.City order by o.Total_Amount desc) as rnk 
    from customers c 
    join orders o 
    on c.Customer_ID =  o.Customer_ID )
    select Name,
    City
    from val 
    where rnk = 1;
