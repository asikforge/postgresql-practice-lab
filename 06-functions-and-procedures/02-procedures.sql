-- Insert a customer using input parameters.
CREATE OR REPLACE PROCEDURE add_customer(
    p_first_name VARCHAR,
    p_last_name VARCHAR,
    p_email VARCHAR,
    p_country VARCHAR,
    p_city VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO customers (first_name, last_name, email, country, city)
    VALUES (p_first_name, p_last_name, p_email, p_country, p_city);
END;
$$;

-- Example call (use a unique email each time).
CALL add_customer(
    'Md',
    'Khan',
    'khan@example.com',
    'Bangladesh',
    'Dhaka'
);

-- Verify:
SELECT *
FROM customers
WHERE email = 'khan@example.com';

-- Remove the procedure if needed:
-- DROP PROCEDURE IF EXISTS add_customer(VARCHAR, VARCHAR, VARCHAR, VARCHAR, VARCHAR);
