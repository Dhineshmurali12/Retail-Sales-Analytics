-- =====================================================
-- File: 05_Business_KPIs.sql
-- Project: Retail Sales Analytics
-- Description: Executive Business KPIs
-- =====================================================

---------------------------------------------------------
-- Query 1: Total Revenue
---------------------------------------------------------

SELECT
    ROUND(SUM(payment_value),2) AS Total_Revenue
FROM payments_cleaned;


---------------------------------------------------------
-- Query 2: Average Order Value
---------------------------------------------------------

SELECT
    ROUND(AVG(payment_value),2) AS Average_Order_Value
FROM payments_cleaned;


---------------------------------------------------------
-- Query 3: Total Customers
---------------------------------------------------------

SELECT
    COUNT(DISTINCT customer_unique_id) AS Total_Customers
FROM customers_cleaned;


---------------------------------------------------------
-- Query 4: Total Sellers
---------------------------------------------------------

SELECT
    COUNT(DISTINCT seller_id) AS Total_Sellers
FROM sellers_cleaned;


---------------------------------------------------------
-- Query 5: Total Products
---------------------------------------------------------

SELECT
    COUNT(DISTINCT product_id) AS Total_Products
FROM products_cleaned;


---------------------------------------------------------
-- Query 6: Total Delivered Orders
---------------------------------------------------------

SELECT
    COUNT(*) AS Delivered_Orders
FROM orders_cleaned
WHERE order_status='delivered';


---------------------------------------------------------
-- Query 7: Average Review Score
---------------------------------------------------------

SELECT
    ROUND(AVG(review_score),2) AS Average_Review
FROM reviews_cleaned;


---------------------------------------------------------
-- Query 8: Top 10 Highest Payment Orders
---------------------------------------------------------

SELECT
    order_id,
    payment_value
FROM payments_cleaned
ORDER BY payment_value DESC
LIMIT 10;