-- 31. Every customer and their order count, including zero.
SELECT c.customer_id, c.first_name, COUNT(o.order_id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name
ORDER BY c.customer_id;

-- 32. Customers who have never ordered.
SELECT c.first_name, c.last_name
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- 33. Total spending per customer, including customers with zero spending.
SELECT c.customer_id, c.first_name,
       COALESCE(SUM(b.price * o.quantity), 0) AS total_spent
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
LEFT JOIN books AS b ON b.book_id = o.book_id
GROUP BY c.customer_id, c.first_name;

-- 34. Every book and how many times it was ordered (RIGHT JOIN example).
SELECT b.title, COUNT(o.order_id) AS times_ordered
FROM orders AS o
RIGHT JOIN books AS b ON b.book_id = o.book_id
GROUP BY b.book_id, b.title;

-- 35. Books that have never been ordered.
SELECT b.title
FROM books AS b
LEFT JOIN orders AS o ON o.book_id = b.book_id
WHERE o.order_id IS NULL;

-- 36. FULL JOIN: unmatched customers or unmatched orders.
SELECT c.first_name, o.order_id
FROM customers AS c
FULL JOIN orders AS o ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL OR o.order_id IS NULL;

-- 37. Every customer-book combination (8 x 8 = 64 rows with seed data).
SELECT c.first_name, b.title
FROM customers AS c
CROSS JOIN books AS b;

-- 38. NATURAL JOIN demonstration. Use cautiously: matching column names
-- are joined automatically, so schema changes can alter the result.
SELECT *
FROM orders
NATURAL JOIN customers;
