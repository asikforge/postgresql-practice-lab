-- IMPORTANT: inspect rows with SELECT before changing or deleting data.

-- 1. Set The Alchemist stock to 30.
SELECT * FROM books WHERE title = 'The Alchemist';
UPDATE books
SET stock = 30
WHERE title = 'The Alchemist';

-- 2. Increase Fantasy book prices by 10%.
SELECT * FROM books WHERE genre = 'Fantasy';
UPDATE books
SET price = ROUND(price * 1.10, 2)
WHERE genre = 'Fantasy';

-- 3. Mark order 3 as delivered.
SELECT * FROM orders WHERE order_id = 3;
UPDATE orders
SET status = 'Delivered'
WHERE order_id = 3;

-- 4. Fill missing customer cities.
SELECT * FROM customers WHERE city IS NULL;
UPDATE customers
SET city = 'Unknown'
WHERE city IS NULL;

-- 5. Delete cancelled orders.
SELECT * FROM orders WHERE status = 'Cancelled';
-- Run only when you intend to permanently delete these rows:
-- DELETE FROM orders WHERE status = 'Cancelled';

-- 6. This customer delete is expected to fail if that customer has orders,
-- because orders.customer_id references customers.customer_id.
-- DELETE FROM customers WHERE customer_id = 1;
