-- Run each statement deliberately; these commands change table structure.

-- 1. Add a phone column.
ALTER TABLE customers
ADD COLUMN phone VARCHAR(20);

-- 2. Rename first_name and then restore its original name.
ALTER TABLE customers
RENAME COLUMN first_name TO customer_first_name;

ALTER TABLE customers
RENAME COLUMN customer_first_name TO first_name;

-- 3. Change phone column type.
ALTER TABLE customers
ALTER COLUMN phone TYPE VARCHAR(30);

-- 4. Set and then remove a default value.
ALTER TABLE books
ALTER COLUMN stock SET DEFAULT 10;

ALTER TABLE books
ALTER COLUMN stock DROP DEFAULT;

-- 5. NOT NULL fails if any existing phone value is NULL.
-- First populate phone values, then run SET NOT NULL if desired.
-- ALTER TABLE customers ALTER COLUMN phone SET NOT NULL;
-- ALTER TABLE customers ALTER COLUMN phone DROP NOT NULL;

-- 6. Add and remove a CHECK constraint.
ALTER TABLE books
ADD CONSTRAINT chk_books_price_positive CHECK (price > 0);

ALTER TABLE books
DROP CONSTRAINT chk_books_price_positive;

-- 7. Add and remove a UNIQUE constraint.
ALTER TABLE customers
ADD CONSTRAINT uq_customers_phone UNIQUE (phone);

ALTER TABLE customers
DROP CONSTRAINT uq_customers_phone;

-- 8. Remove the phone column.
ALTER TABLE customers
DROP COLUMN phone;

-- 9. Rename books and restore the original table name.
ALTER TABLE books RENAME TO library_books;
ALTER TABLE library_books RENAME TO books;
