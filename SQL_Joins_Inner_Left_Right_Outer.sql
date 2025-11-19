CREATE DATABASE rishi;
USE rishi;

SHOW DATABASES;

-- Creating customer table
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    email VARCHAR(100)
);

DESC customer;

-- Creating orders table (FIXED FOREIGN KEY)
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    amount DECIMAL(10,2),
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

-- Inserting values into customer table
INSERT INTO customer (customer_id, customer_name, email) VALUES
(1, 'Doe', 'john@example.com'),
(2, 'rishi', 'rishi@example.com'),
(3, 'Bob', 'bob@example.com'),
(4, 'Maria', 'maria@example.com'),
(5, 'David', 'david@example.com');

-- Inserting values into orders table
INSERT INTO orders (order_id, order_date, amount, customer_id) VALUES
(101, '2024-01-10', 150.00, 1),
(102, '2024-01-12', 200.00, 2),
(103, '2024-01-15', 50.00, 1),
(104, '2024-01-18', 350.00, 3),
(105, '2024-01-20', 90.00, 2);

-- INNER JOIN (customers with orders)
SELECT c.customer_name, o.order_id, o.amount
FROM customer c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;

-- LEFT JOIN (all customers, even without orders)
SELECT c.customer_name, o.order_id, o.amount
FROM customer c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;
