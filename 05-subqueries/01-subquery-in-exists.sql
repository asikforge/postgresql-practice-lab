-- 1. Books priced above the overall average.
SELECT *
FROM books
WHERE price > (SELECT AVG(price) FROM books);

-- 2. The most expensive book(s).
SELECT title, price
FROM books
WHERE price = (SELECT MAX(price) FROM books);

-- 3. The least expensive book(s).
SELECT title, price
FROM books
WHERE price = (SELECT MIN(price) FROM books);

-- 4. Books ordered at least once (IN).
SELECT title
FROM books
WHERE book_id IN (SELECT book_id FROM orders);

-- 5. Books never ordered (NOT IN).
SELECT title
FROM books
WHERE book_id NOT IN (SELECT book_id FROM orders);

-- 6. Customers who have placed at least one order.
SELECT first_name
FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders);

-- 7. Customers with at least one delivered order (EXISTS).
SELECT c.first_name
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
      AND o.status = 'Delivered'
);

-- 8. Show each book beside the overall average price.
SELECT title, price,
       (SELECT AVG(price) FROM books) AS overall_avg_price
FROM books;

-- 9. Show each customer beside their order count.
SELECT c.first_name,
       (SELECT COUNT(*)
        FROM orders AS o
        WHERE o.customer_id = c.customer_id) AS total_orders
FROM customers AS c;
