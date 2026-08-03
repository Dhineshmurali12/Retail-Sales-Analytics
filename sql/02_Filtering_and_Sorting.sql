-- Show all delivered orders

SELECT *
FROM orders_cleaned
WHERE order_status = 'delivered';

-- Show cancelled orders

SELECT *
FROM orders_cleaned
WHERE order_status = 'canceled';

SELECT *
FROM customers_cleaned
WHERE customer_state = 'SP';

SELECT *
FROM sellers_cleaned
WHERE seller_state = 'SP';

SELECT
    product_id,
    product_name_lenght
FROM products_cleaned
WHERE product_name_lenght > 50;

SELECT
    order_id,
    payment_value
FROM payments_cleaned
ORDER BY payment_value DESC
LIMIT 10;

SELECT
    order_id,
    payment_value
FROM payments_cleaned
ORDER BY payment_value ASC
LIMIT 10;

SELECT
    customer_id,
    customer_zip_code_prefix
FROM customers_cleaned
ORDER BY customer_zip_code_prefix
LIMIT 20;