CREATE DATABASE bookdb;
USE bookdb;

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    bookName VARCHAR(255) NOT NULL,
    category VARCHAR(255) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    publishYear YEAR NOT NULL
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fullName VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
);

INSERT INTO books (bookName, category, price, publishYear) VALUES
('Mật mã Da Vinci', 'Trinh thám', 85000, 2018),
('Sherlock Holmes', 'Trinh thám', 120000, 2015),
('Harry Potter', 'Fantasy', 150000, 2007),
('Nhà giả kim', 'Tiểu thuyết', 70000, 2019),
('Gone Girl', 'Trinh thám', 95000, 2014),
('Sapiens', 'Khoa học', 200000, 2021),
('The Hobbit', 'Fantasy', 180000, 2010);


INSERT INTO customers (fullName, email) VALUES
('Nguyen Van A', 'vana@gmail.com'),
('Tran Thi B', 'thib@yahoo.com'),
('Le Van C', 'van.c@gmail.com'),
('Pham Thi D', 'dpham@outlook.com');

SELECT *
FROM books
WHERE category = 'Trinh thám'
  AND price < 100000;
    
SELECT *
FROM customers
WHERE email LIKE '%@gmail.com';

SELECT *
FROM books
ORDER BY price DESC
LIMIT 3;

UPDATE books
SET price = price * 0.9
WHERE publishYear < 2020;