CREATE DATABASE manage_supermarket;
USE manage_supermarket;

-- =========================================================
-- 1. TẠO BẢNG SẢN PHẨM (PRODUCTS)
-- =========================================================
CREATE TABLE PRODUCT (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);

-- =========================================================
-- 2. CHÈN DỮ LIỆU MẪU
-- =========================================================
INSERT INTO PRODUCT (ProductID, ProductName, Category, OriginalPrice)
VALUES 
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

-- =========================================================
-- 3. THỰC THI CẬP NHẬT ĐÚNG NGHIỆP VỤ
-- Mục tiêu: Chỉ giảm 10% cho ngành hàng 'Electronics'
-- =========================================================
SET SQL_SAFE_UPDATES = 0;
UPDATE PRODUCT
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';

-- =========================================================
-- 4. KIỂM TRA KẾT QUẢ
-- =========================================================
SELECT * FROM PRODUCT;