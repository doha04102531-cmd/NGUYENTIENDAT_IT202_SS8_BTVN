
CREATE DATABASE cntt3_ss8_btvn;
USE cntt3_ss8_btvn;

CREATE TABLE Category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender TINYINT CHECK (gender IN (0, 1)), -- 0: Nữ, 1: Nam
    birthday DATE
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(200) NOT NULL,
    price DECIMAL(15, 2) NOT NULL CHECK (price > 0),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);


CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Detail (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(15, 2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);


INSERT INTO Category (category_name) 
VALUES 
	('Điện tử'), 
    ('Gia dụng'), 
    ('Thời trang');

INSERT INTO Customer (fullname, email, gender, birthday) 
VALUES 
		('Nguyễn Văn A', 'a@gmail.com', 1, '2000-05-15'),
		('Trần Thị B', 'b@gmail.com', 0, '1995-10-20'),
		('Lê Văn C', 'c@gmail.com', 1, '2005-02-10'),
		('Phạm Minh D', 'd@gmail.com', 1, '1988-12-30'),
		('Hoàng Anh E', 'e@gmail.com', 0, '2002-07-05');


INSERT INTO Product (product_name, price, category_id) 
VALUES 
		('iPhone 15', 25000000, 1),
		('Tủ lạnh Samsung', 15000000, 2),
		('Áo sơ mi', 500000, 3),
		('Laptop Dell', 20000000, 1),
		('Nồi cơm điện', 1200000, 2);


INSERT INTO Orders (customer_id) 
VALUES (1), (2);

INSERT INTO Order_Detail 
VALUES 
	(1, 1, 1, 25000000), 
    (1, 3, 2, 500000), 
    (2, 2, 1, 15000000);
    

UPDATE Product 
SET price = 24500000 
WHERE product_name = 'iPhone 15';


UPDATE Customer 
SET email = 'a_new@gmail.com' 
WHERE fullname = 'Nguyễn Văn A';


DELETE FROM Order_Detail 
WHERE order_id = 1 AND product_id = 3;

SELECT fullname, email, 
    CASE 
        WHEN gender = 1 THEN 'Nam' 
        ELSE 'Nữ' 
    END AS gender_text 
FROM Customer;

SELECT fullname, birthday, (YEAR(NOW()) - YEAR(birthday)) AS age
FROM Customer
ORDER BY birthday DESC
LIMIT 3;

SELECT c.category_name, COUNT(p.product_id) AS total_products
FROM Category c
JOIN Product p ON c.category_id = p.category_id
GROUP BY c.category_name
HAVING total_products >= 2;

