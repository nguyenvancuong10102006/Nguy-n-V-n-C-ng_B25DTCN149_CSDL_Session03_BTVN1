-- thay vì chèn id vào INTO PRODUCTS em sử dụng AUTO_INCREMENT nó sẽ tự động điền id dầy đủ theo thứ tự mà không cần nhập  
-- Ở DÒNG 23 BÀI ĐÃ KHÔNG CÓ mệnh đề where ở cuối câu lệnh này gây ra lỗi dữ liệu khi hệ thống quét không phân biệt đó là electroncs hay food

SET SQL_SAFE_UPDATES = 0;
USE ecommerce_db;
DROP TABLE IF EXISTS PRODUCTS; 

CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY AUTO_INCREMENT, 
    ProductName VARCHAR(150) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    OriginalPrice DECIMAL(18, 2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO PRODUCTS (ProductName, Category, OriginalPrice)
VALUES 
    ('iPhone 15', 'Electronics', 20000000),
    ('Samsung Refrigerator', 'Electronics', 15000000),
    ('Water Spinach', 'Food', 10000),
    ('Filtered Fresh Milk 4', 'Food', 28000);
UPDATE PRODUCTS 
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics'; 
SELECT * FROM PRODUCTS;