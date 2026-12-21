-- 1. Show book titles and prices from low to high.
SELECT title, price
FROM books
ORDER BY price ASC;

-- 2. Use readable column aliases.
SELECT title AS "Book Name", price AS "Price (USD)"
FROM books;

-- 3. Show the three most expensive books.
SELECT title, price
FROM books
ORDER BY price DESC
LIMIT 3;

-- 4. Page 2: three books per page, ordered from most expensive.
SELECT title, price
FROM books
ORDER BY price DESC
LIMIT 3 OFFSET 3;

-- 5. Join first and last name.
SELECT first_name || ' ' || last_name AS full_name
FROM customers;

-- Alternative using CONCAT.
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM customers;

-- 6. Calculate a 10% discount.
SELECT title, price, ROUND(price * 0.90, 2) AS discounted_price
FROM books;
