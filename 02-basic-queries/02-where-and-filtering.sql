-- 7. List countries without duplicates.
SELECT DISTINCT country
FROM customers;

-- 8. Show customers from Bangladesh.
SELECT first_name, last_name, city
FROM customers
WHERE country = 'Bangladesh';

-- 9. Fantasy or Sci-Fi books.
SELECT *
FROM books
WHERE genre IN ('Fantasy', 'Sci-Fi');

-- 10. Price between 12 and 20, and stock greater than 20.
SELECT *
FROM books
WHERE price BETWEEN 12 AND 20
  AND stock > 20;

-- 11. Customers who are not from the USA.
SELECT *
FROM customers
WHERE NOT country = 'USA';

-- 12. Customers whose city is unknown (NULL).
SELECT first_name, last_name
FROM customers
WHERE city IS NULL;
