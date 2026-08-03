-- =====================================================
-- File: 04_Joins.sql
-- Project: Retail Sales Analytics
-- Author: Dhinesh Murali
-- Description: SQL JOIN queries for business analysis.
-- =====================================================

---------------------------------------------------------
-- Query 1: Orders with Customer Information
---------------------------------------------------------

SELECT
    o.order_id,
    o.order_status,
    c.customer_city,
    c.customer_state
FROM orders_cleaned o
INNER JOIN customers_cleaned c
ON o.customer_id = c.customer_id
LIMIT 10;


---------------------------------------------------------
-- Query 2: Orders with Payment Details
---------------------------------------------------------

SELECT
    o.order_id,
    o.order_status,
    p.payment_type,
    p.payment_value
FROM orders_cleaned o
INNER JOIN payments_cleaned p
ON o.order_id = p.order_id
LIMIT 10;


---------------------------------------------------------
-- Query 3: Order Items with Product Information
---------------------------------------------------------

SELECT
    oi.order_id,
    oi.product_id,
    p.product_category_name
FROM order_items_cleaned oi
INNER JOIN products_cleaned p
ON oi.product_id = p.product_id
LIMIT 10;


---------------------------------------------------------
-- Query 4: Seller Information
---------------------------------------------------------

SELECT
    oi.order_id,
    oi.seller_id,
    s.seller_city,
    s.seller_state
FROM order_items_cleaned oi
INNER JOIN sellers_cleaned s
ON oi.seller_id = s.seller_id
LIMIT 10;


---------------------------------------------------------
-- Query 5: Customer Orders by State
---------------------------------------------------------

SELECT
    c.customer_state,
    COUNT(o.order_id) AS Total_Orders
FROM customers_cleaned c
INNER JOIN orders_cleaned o
ON c.customer_id = o.customer_id
GROUP BY c.customer_state
ORDER BY Total_Orders DESC;


---------------------------------------------------------
-- Query 6: Revenue by Payment Type
---------------------------------------------------------

SELECT
    p.payment_type,
    ROUND(SUM(p.payment_value),2) AS Revenue
FROM orders_cleaned o
INNER JOIN payments_cleaned p
ON o.order_id = p.order_id
GROUP BY p.payment_type
ORDER BY Revenue DESC;


---------------------------------------------------------
-- Query 7: Number of Products Sold by Category
---------------------------------------------------------

SELECT
    pr.product_category_name,
    COUNT(oi.product_id) AS Products_Sold
FROM order_items_cleaned oi
INNER JOIN products_cleaned pr
ON oi.product_id = pr.product_id
GROUP BY pr.product_category_name
ORDER BY Products_Sold DESC
LIMIT 10;


---------------------------------------------------------
-- Query 8: Sellers by State
---------------------------------------------------------

SELECT
    s.seller_state,
    COUNT(DISTINCT s.seller_id) AS Total_Sellers
FROM sellers_cleaned s
GROUP BY s.seller_state
ORDER BY Total_Sellers DESC;