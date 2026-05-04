CREATE DATABASE SalesDB;
USE SalesDB;
CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender INT DEFAULT 1,
    email VARCHAR(100) UNIQUE,
    birth_date DATE
);

CREATE TABLE Category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
	order_date DATE ,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Detail (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);
INSERT INTO Category(category_name) VALUES
('Điện tử'),('Thời trang'),('Gia dụng');

INSERT INTO Customer(full_name,gender,email,birth_date) VALUES
('A',1,'a@gmail.com','2000-01-01'),
('B',0,'b@gmail.com','1998-01-01');

INSERT INTO Product(product_name,price,category_id) VALUES
('Laptop',1500,1),
('Phone',800,1),
('Shirt',20,2);

INSERT INTO Orders(customer_id) VALUES (1),(2);

INSERT INTO Order_Detail VALUES
(1,1,1,1500),
(1,3,2,20),
(2,2,1,800);

UPDATE Product SET price = 1700 WHERE product_id = 1;

UPDATE Customer SET email='new@gmail.com' WHERE customer_id=2;

DELETE FROM Order_Detail WHERE order_id=1 AND product_id=3;

SELECT full_name,email,
CASE WHEN gender=1 THEN 'Nam' ELSE 'Nữ' END AS gender_text
FROM Customer;

SELECT full_name, YEAR(NOW())-YEAR(birth_date) AS age
FROM Customer
ORDER BY age ASC
LIMIT 3;

SELECT o.order_id, c.full_name
FROM Orders o JOIN Customer c ON o.customer_id=c.customer_id;

SELECT c.category_name, COUNT(*) total
FROM Product p JOIN Category c ON p.category_id=c.category_id
GROUP BY c.category_name
HAVING COUNT(*)>=2;

SELECT * FROM Product
WHERE price > (SELECT AVG(price) FROM Product);

SELECT * FROM Customer
WHERE customer_id NOT IN (SELECT customer_id FROM Orders);

SELECT c.category_name, SUM(od.quantity*od.price) revenue
FROM Order_Detail od
JOIN Product p ON od.product_id=p.product_id
JOIN Category c ON p.category_id=c.category_id
GROUP BY c.category_name;
SELECT * FROM Product p
WHERE price = (
  SELECT MAX(price)
  FROM Product
  WHERE category_id = p.category_id
);

SELECT full_name FROM Customer
WHERE customer_id IN (
  SELECT customer_id FROM Orders
  WHERE order_id IN (
    SELECT order_id FROM Order_Detail
    WHERE product_id IN (
      SELECT product_id FROM Product
      WHERE category_id = (
        SELECT category_id FROM Category
        WHERE category_name='Điện tử'
)))) ;