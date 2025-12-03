
--NHÓM 1: DOANH THU & HIỆU QUẢ KHUYẾN MÃI
-- 1.1 Top 10 sản phẩm theo doanh thu (rating > 0)
WITH FP AS (
    SELECT id, title 
    FROM products 
    WHERE rating > 0
)
SELECT TOP 10 
    p.id,
    p.title,
    SUM(o.total) AS TotalRevenue,
    SUM(o.quantity) AS Units
FROM orders o
JOIN FP p ON o.product_id = p.id
GROUP BY p.id, p.title
ORDER BY TotalRevenue DESC;

-- 1.2 Hiệu quả Discount (so sánh doanh thu, AOV giữa Discounted và No Discount)
WITH FO AS (
    SELECT o.*
    FROM orders o
    JOIN products p ON o.product_id = p.id
    WHERE p.rating > 0
)
SELECT 
    CASE WHEN discount > 0 THEN 'Discounted' ELSE 'No Discount' END AS DiscountStatus,
    SUM(total) AS TotalRevenue,
    AVG(total) AS AOV,
    SUM(quantity) AS Units,
    COUNT(*) AS Orders
FROM FO
GROUP BY CASE WHEN discount > 0 THEN 'Discounted' ELSE 'No Discount' END;




--NHÓM 2: QUẢN LÝ SẢN PHẨM & HIỆU SUẤT
-- 2.1 Top 10 sản phẩm có rating thấp (<=3) nhưng doanh thu cao
SELECT TOP 10 
    p.title,
    p.rating,
    SUM(o.total) AS TotalRevenue
FROM products p
JOIN orders o ON p.id = o.product_id
WHERE p.rating <= 3
GROUP BY p.title, p.rating
ORDER BY TotalRevenue DESC;

-- 2.2 Top 10 sản phẩm giá cao nhưng bán ít (có rating > 0)
WITH ProductSales AS (
    SELECT 
        p.title, 
        p.price,
        SUM(o.quantity) AS TotalQty
    FROM products p
    JOIN orders o ON p.id = o.product_id
    WHERE p.rating > 0
    GROUP BY p.title, p.price
)
SELECT TOP 10 *
FROM ProductSales
ORDER BY price DESC, TotalQty ASC;


--NHÓM 3: KHÁCH HÀNG & HÀNH VI MUA SẮM
-- 3.1 Top 5 khách hàng chi tiêu cao nhất
SELECT TOP 5 
    u.name AS CustomerName,
    SUM(o.total) AS TotalSpent
FROM orders o
JOIN users u ON o.user_id = u.id
GROUP BY u.name
ORDER BY TotalSpent DESC;

-- 3.2 Doanh thu theo bang/tỉnh (Top 10 khu vực)
SELECT TOP 10
    u.state,
    SUM(o.total) AS TotalRevenue
FROM orders o
JOIN users u ON o.user_id = u.id
GROUP BY u.state
ORDER BY TotalRevenue DESC;

-- 3.3 Doanh thu theo nhóm tuổi (18-24, 25-40, 40+)
WITH UserAgeGroup AS (
    SELECT 
        id,
        CASE 
            WHEN DATEDIFF(YEAR, CAST(birth_date AS DATE), GETDATE()) < 25 THEN '18-24'
            WHEN DATEDIFF(YEAR, CAST(birth_date AS DATE), GETDATE()) BETWEEN 25 AND 40 THEN '25-40'
            ELSE '40+' END AS AgeGroup
    FROM users
)
SELECT 
    AgeGroup,
    SUM(o.total) AS TotalRevenue
FROM orders o
JOIN UserAgeGroup ag ON o.user_id = ag.id
GROUP BY AgeGroup
ORDER BY TotalRevenue DESC;


 --NHÓM 4: ĐÁNH GIÁ & CHẤT LƯỢNG SẢN PHẨM
-- 4.1 Mối quan hệ giữa Rating và doanh thu (trung bình doanh thu theo rating)
WITH ProductRevenue AS (
    SELECT 
        p.id,
        p.rating,
        SUM(o.total) AS TotalRevenue
    FROM products p
    JOIN orders o ON p.id = o.product_id
    WHERE p.rating > 0
    GROUP BY p.id, p.rating
)
SELECT rating, AVG(TotalRevenue) AS AvgRevenue
FROM ProductRevenue
GROUP BY rating
ORDER BY rating DESC;
-- 4.2 Top 5 sản phẩm có điểm đánh giá trung bình cao nhất (từ bảng reviews)
SELECT TOP 5 
    p.title,
    AVG(r.rating) AS AvgReviewRating
FROM reviews r
JOIN products p ON r.product_id = p.id
GROUP BY p.title
ORDER BY AvgReviewRating DESC;
