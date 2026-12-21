-- 19. Total number of customers.
SELECT COUNT(*) AS total_customers
FROM customers;

-- 20. Average, maximum and minimum book prices.
SELECT ROUND(AVG(price), 2) AS avg_price,
       MAX(price) AS max_price,
       MIN(price) AS min_price
FROM books;

-- 21. Number of books in each genre.
SELECT genre, COUNT(*) AS total_books
FROM books
GROUP BY genre;

-- 22. Countries with more than two customers.
SELECT country, COUNT(*) AS total_customers
FROM customers
GROUP BY country
HAVING COUNT(*) > 2;

-- 23. Genres with an average price greater than 14.
SELECT genre, ROUND(AVG(price), 2) AS avg_price
FROM books
GROUP BY genre
HAVING AVG(price) > 14;

-- 24. Number of orders by status.
SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status;

-- 25. Quantity statistics for June 2023.
SELECT SUM(quantity) AS total_qty,
       ROUND(AVG(quantity), 2) AS avg_qty,
       MAX(quantity) AS max_qty,
       MIN(quantity) AS min_qty
FROM orders
WHERE order_date >= DATE '2023-06-01'
  AND order_date < DATE '2023-07-01';
-- Done Aggregate funk
