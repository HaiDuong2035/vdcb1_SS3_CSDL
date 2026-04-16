-- Tại đoạn mã gốc thiếu where trong lệnh update khiến cho các mặt hàng không phải điện tử cũng bị giảm giá
create database vdcb1;
use vdcb1;
CREATE TABLE PRODUCTS (
	ProductID INT PRIMARY KEY,
	ProductName VARCHAR(100),
	Category VARCHAR(50),
	OriginalPrice DECIMAL(18, 2)
);
INSERT INTO PRODUCTS (ProductID, ProductName, Category,OriginalPrice)
VALUES (1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);
set sql_safe_updates = 0;
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
where Category = "Electronics";