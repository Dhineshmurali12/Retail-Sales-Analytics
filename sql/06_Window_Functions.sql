-- =====================================================
-- File: 06_Window_Functions.sql
-- Project: Retail Sales Analytics
-- Description: SQL Window Functions
-- =====================================================

---------------------------------------------------------
-- Query 1: Rank Highest Payments
---------------------------------------------------------

SELECT
    order_id,
    payment_value,
    RANK() OVER(
        ORDER BY payment_value DESC
    ) AS Payment_Rank
FROM payments_cleaned;


---------------------------------------------------------
-- Query 2: Dense Rank Highest Payments
---------------------------------------------------------

SELECT
    order_id,
    payment_value,
    DENSE_RANK() OVER(
        ORDER BY payment_value DESC
    ) AS Dense_Rank
FROM payments_cleaned;


---------------------------------------------------------
-- Query 3: Row Number
---------------------------------------------------------

SELECT
    order_id,
    payment_value,
    ROW_NUMBER() OVER(
        ORDER BY payment_value DESC
    ) AS Row_Num
FROM payments_cleaned;


---------------------------------------------------------
-- Query 4: Top 10 Payments Using Rank
---------------------------------------------------------

SELECT *
FROM
(
    SELECT
        order_id,
        payment_value,
        RANK() OVER(
            ORDER BY payment_value DESC
        ) AS Payment_Rank
    FROM payments_cleaned
)
WHERE Payment_Rank <= 10;