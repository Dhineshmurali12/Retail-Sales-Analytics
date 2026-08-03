SELECT COUNT(*)
FROM orders_cleaned;

SELECT COUNT(*)
FROM orders_cleaned
WHERE order_status='delivered';

SELECT COUNT(*)
FROM orders_cleaned
WHERE order_status='canceled';

SELECT DISTINCT order_status
FROM orders_cleaned;

SELECT *
FROM orders_cleaned
LIMIT 10;

-- Business Question:
-- How many orders have been successfully delivered?

SELECT COUNT(*)
FROM orders_cleaned
WHERE order_status='delivered';