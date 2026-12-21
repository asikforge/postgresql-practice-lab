-- 26. Customer name, book title and quantity for each order.
SELECT c.first_name, b.title, o.quantity
FROM orders AS o
INNER JOIN customers AS c ON c.customer_id = o.customer_id
INNER JOIN books AS b ON b.book_id = o.book_id;

-- 27. Full customer name, book title and total price for delivered orders.
SELECT c.first_name || ' ' || c.last_name AS full_name,
       b.title AS book_name,
       b.price * o.quantity AS total_price
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN books AS b ON b.book_id = o.book_id
WHERE o.status = 'Delivered';

-- 28. Books purchased by customers from Bangladesh (no duplicates).
SELECT DISTINCT b.title
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN books AS b ON b.book_id = o.book_id
WHERE c.country = 'Bangladesh';

-- 29. Total sales by genre.
SELECT b.genre, SUM(b.price * o.quantity) AS total_sales
FROM orders AS o
JOIN books AS b ON b.book_id = o.book_id
GROUP BY b.genre
ORDER BY total_sales DESC;

-- 30. Total spending by country for delivered orders.
SELECT c.country, SUM(b.price * o.quantity) AS total_spent
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN books AS b ON b.book_id = o.book_id
WHERE o.status = 'Delivered'
GROUP BY c.country;
