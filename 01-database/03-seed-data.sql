-- Sample customers
INSERT INTO customers (first_name, last_name, email, country, city) VALUES
('Rahim', 'Uddin', 'rahim@gmail.com', 'Bangladesh', 'Dhaka'),
('Karim', 'Hasan', 'karim@yahoo.com', 'Bangladesh', 'Chittagong'),
('John', 'Smith', 'john@gmail.com', 'USA', 'New York'),
('Emma', 'Brown', 'emma@outlook.com', 'UK', 'London'),
('Salma', 'Akter', 'salma@gmail.com', 'Bangladesh', 'Sylhet'),
('Mike', 'Davis', 'mike@yahoo.com', 'USA', 'Chicago'),
('Sophie', 'Taylor', 'sophie@gmail.com', 'UK', NULL),
('Nabil', 'Khan', 'nabil@gmail.com', 'Bangladesh', 'Dhaka');

-- Sample books
INSERT INTO books (title, genre, price, stock) VALUES
('The Hobbit', 'Fantasy', 15.99, 20),
('The Great Gatsby', 'Classic', 10.50, 35),
('Dune', 'Sci-Fi', 18.75, 12),
('Harry Potter', 'Fantasy', 22.00, 50),
('The Alchemist', 'Fiction', 12.25, 0),
('Sapiens', 'History', 19.99, 18),
('1984', 'Sci-Fi', 11.00, 25),
('Atomic Habits', 'Self-Help', 16.50, 40);

-- Sample orders
INSERT INTO orders (customer_id, book_id, quantity, order_date, status) VALUES
(1, 1, 2, '2023-06-01', 'Delivered'),
(1, 4, 1, '2023-06-05', 'Delivered'),
(2, 3, 1, '2023-06-07', 'Pending'),
(3, 2, 3, '2023-06-10', 'Delivered'),
(4, 6, 1, '2023-06-12', 'Cancelled'),
(5, 8, 2, '2023-06-15', 'Delivered'),
(3, 7, 1, '2023-06-18', 'Delivered'),
(2, 1, 1, '2023-06-20', 'Delivered'),
(6, 4, 2, '2023-06-22', 'Pending'),
(1, 8, 1, '2023-06-25', 'Delivered');
