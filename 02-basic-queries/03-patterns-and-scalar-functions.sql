-- 13. Titles beginning with 'The'.
SELECT *
FROM books
WHERE title LIKE 'The%';

-- 14. Email addresses ending in gmail.com.
SELECT *
FROM customers
WHERE email LIKE '%gmail.com';

-- 15. Find 'potter', case-insensitively.
SELECT *
FROM books
WHERE title ILIKE '%potter%';

-- 16. Uppercase names and lowercase emails for USA and UK customers.
SELECT UPPER(first_name) AS first_name,
       LOWER(email) AS email
FROM customers
WHERE country IN ('USA', 'UK');

-- 17. Show title length, longest first.
SELECT title, LENGTH(title) AS name_length
FROM books
ORDER BY name_length DESC;

-- 18. Replace NULL city values in the output.
SELECT first_name,
       COALESCE(city, 'Not Provided') AS city
FROM customers;
