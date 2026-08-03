-- =====================================================
-- File: 03_Aggregations.sql
-- Project: Retail Sales Analytics
-- Author: Dhinesh Murali
-- Description: Aggregation queries for business insights.
-- =====================================================

---------------------------------------------------------
-- Query 1: Orders by Status
---------------------------------------------------------

SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM orders_cleaned
GROUP BY order_status
ORDER BY Total_Orders DESC;


---------------------------------------------------------
-- Query 2: Customers by State
---------------------------------------------------------

SELECT
    customer_state,
    COUNT(*) AS Total_Customers
FROM customers_cleaned
GROUP BY customer_state
ORDER BY Total_Customers DESC;


---------------------------------------------------------
-- Query 3: Sellers by State
---------------------------------------------------------

SELECT
    seller_state,
    COUNT(*) AS Total_Sellers
FROM sellers_cleaned
GROUP BY seller_state
ORDER BY Total_Sellers DESC;


---------------------------------------------------------
-- Query 4: Average Payment by Payment Type
---------------------------------------------------------

SELECT
    payment_type,
    ROUND(AVG(payment_value),2) AS Average_Payment
FROM payments_cleaned
GROUP BY payment_type
ORDER BY Average_Payment DESC;


---------------------------------------------------------
-- Query 5: Revenue by Payment Type
---------------------------------------------------------

SELECT
    payment_type,
    ROUND(SUM(payment_value),2) AS Total_Revenue
FROM payments_cleaned
GROUP BY payment_type
ORDER BY Total_Revenue DESC;


---------------------------------------------------------
-- Query 6: Top 10 Product Categories
---------------------------------------------------------

SELECT
    product_category_name,
    COUNT(*) AS Total_Products
FROM products_cleaned
GROUP BY product_category_name
ORDER BY Total_Products DESC
LIMIT 10;


---------------------------------------------------------
-- Query 7: Review Score Distribution
---------------------------------------------------------

SELECT
    review_score,
    COUNT(*) AS Total_Reviews
FROM reviews_cleaned
GROUP BY review_score
ORDER BY review_score DESC;


---------------------------------------------------------
-- Query 8: Payment Statistics
---------------------------------------------------------

SELECT
    ROUND(MIN(payment_value),2) AS Minimum_Payment,
    ROUND(MAX(payment_value),2) AS Maximum_Payment,
    ROUND(AVG(payment_value),2) AS Average_Payment,
    ROUND(SUM(payment_value),2) AS Total_Revenue
FROM payments_cleaned;


---------------------------------------------------------
-- Query 9: States Having More Than 1000 Customers
---------------------------------------------------------

SELECT
    customer_state,
    COUNT(*) AS Total_Customers
FROM customers_cleaned
GROUP BY customer_state
HAVING COUNT(*) > 1000
ORDER BY Total_Customers DESC;


---------------------------------------------------------
-- Query 10: Average Review Score
---------------------------------------------------------

SELECT
    ROUND(AVG(review_score),2) AS Average_Review
FROM reviews_cleaned;