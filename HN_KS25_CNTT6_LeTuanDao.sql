create DATABASE ShopManager;
USE ShopManager;


CREATE TABLE Categories (
category_id INT PRIMARY KEY AUTO_INCREMENT,
category_name VARCHAR(200) NOT NULL
);


CREATE TABLE Products(
product_id  INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(200) NOT NULL,
price DECIMAL(18,2) NOT NULL CHECK(price > 0),
stock INT,
category_id INT,
FOREIGN KEY(category_id) REFERENCES Categories(category_id)
);

-- 1
INSERT INTO Categories(category_id, category_name)
VALUE (1,'Điện tử'),
	(2,'Thời trang');
INSERT INTO Products
VALUE (1,'iPhone 15',25000000,10,1),
	(2,'Samsung S23',20000000,5,1),
    (3,'Áo sơ mi nam',500000,50,2),
    (4,'Giày thể thao',1200000,20,2);
    
-- 2
SET sql_safe_updates = 0;

UPDATE Products
SET price = 26000000
WHERE product_id = 1;

UPDATE Products
SET stock = stock + 10
WHERE category_id = 1;
-- 3
DELETE FROM Products
WHERE product_id = 4;

DELETE FROM Products
WHERE price <1000000;

SELECT  p.product_id , p.product_name ,p.price, p.stock, p.category_id
FROM Products p
WHERE stock > 15;


