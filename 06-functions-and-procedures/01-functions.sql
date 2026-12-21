-- Function 1: return a price after a 10% discount.
CREATE OR REPLACE FUNCTION discount_price(p_price NUMERIC)
RETURNS NUMERIC
LANGUAGE SQL
AS $$
    SELECT p_price * 0.90;
$$;

SELECT discount_price(1000);

-- Function 2: count all books.
CREATE OR REPLACE FUNCTION count_all_books()
RETURNS BIGINT
LANGUAGE SQL
AS $$
    SELECT COUNT(*) FROM books;
$$;

SELECT count_all_books();

-- Function 3: combine first and last name.
CREATE OR REPLACE FUNCTION full_customer_name(
    p_first_name VARCHAR,
    p_last_name VARCHAR
)
RETURNS VARCHAR
LANGUAGE SQL
AS $$
    SELECT p_first_name || ' ' || p_last_name;
$$;

SELECT full_customer_name('Md', 'Asik');

-- Remove a function by its signature when needed:
-- DROP FUNCTION IF EXISTS discount_price(NUMERIC);
