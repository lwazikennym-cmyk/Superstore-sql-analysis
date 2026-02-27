 Superstore Sales Analysis
 By Kenneth Sontangane




USE superstore;
DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    row_id INT,
    order_id VARCHAR(20),
    order_date VARCHAR(20),
    ship_date VARCHAR(20),
    ship_mode VARCHAR(30),
    customer_id VARCHAR(20),
    customer_name VARCHAR(50),
    segment VARCHAR(20),
    country VARCHAR(30),
    city VARCHAR(50),
    state VARCHAR(30),
    postal_code VARCHAR(20),
    region VARCHAR(20),
    product_id VARCHAR(20),
    category VARCHAR(30),
    sub_category VARCHAR(30),
    product_name VARCHAR(255),
    sales VARCHAR(20),
    quantity VARCHAR(10),
    discount VARCHAR(10),
    profit VARCHAR(20)
);


SELECT COUNT(*) FROM orders;
SELECT order_date, ship_date FROM orders LIMIT 5;
USE superstore;
SET SQL_SAFE_UPDATES = 0;
UPDATE orders
SET order_date = STR_TO_DATE(order_date, '%d-%m-%Y');

UPDATE orders
SET ship_date = STR_TO_DATE(ship_date, '%d-%m-%Y');
ALTER TABLE orders
MODIFY order_date DATE,
MODIFY ship_date DATE;
SELECT order_date, ship_date FROM orders LIMIT 5;
ALTER TABLE orders
MODIFY sales DECIMAL(10,2),
MODIFY quantity INT,
MODIFY discount DECIMAL(4,2),
MODIFY profit DECIMAL(10,2),
MODIFY row_id INT;
SELECT sales, quantity, discount, profit 
FROM orders 
WHERE sales = '' OR quantity = '' OR discount = '' OR profit = '';
UPDATE orders SET sales = '0' WHERE sales = '';
UPDATE orders SET quantity = '0' WHERE quantity = '';
UPDATE orders SET discount = '0' WHERE discount = '';
UPDATE orders SET profit = '0' WHERE profit = '';
ALTER TABLE orders
MODIFY sales DECIMAL(10,2),
MODIFY quantity INT,
MODIFY discount DECIMAL(4,2),
MODIFY profit DECIMAL(10,2),
MODIFY row_id INT;

SELECT * FROM orders LIMIT 5;

ALTER TABLE orders
MODIFY sales DECIMAL(10,2),
MODIFY quantity INT,
MODIFY discount DECIMAL(4,2),
MODIFY profit DECIMAL(10,2),
MODIFY row_id INT;

SELECT sales, quantity, discount, profit 
FROM orders 
WHERE sales NOT REGEXP '^[0-9.+-]+$' 
OR quantity NOT REGEXP '^[0-9.+-]+$'
OR discount NOT REGEXP '^[0-9.+-]+$'
OR profit NOT REGEXP '^[0-9.+-]+$';

SELECT sales, quantity, discount, profit 
FROM orders 
WHERE sales NOT REGEXP '^[0-9.+-]+$' 
OR quantity NOT REGEXP '^[0-9.+-]+$'
OR discount NOT REGEXP '^[0-9.+-]+$'
OR profit NOT REGEXP '^[0-9.+-]+$'
LIMIT 10;

ALTER TABLE orders
MODIFY sales DECIMAL(10,2),
MODIFY quantity DECIMAL(10,3),
MODIFY discount DECIMAL(10,3),
MODIFY profit DECIMAL(10,2),
MODIFY row_id INT;

ALTER TABLE orders MODIFY sales DECIMAL(10,2);

SELECT sales FROM orders 
WHERE sales NOT REGEXP '^-?[0-9]+\.?[0-9]*$'
LIMIT 10;

SELECT row_id, order_id, order_date, product_name, sales, quantity 
FROM orders LIMIT 5;

DELETE FROM orders 
WHERE sales NOT REGEXP '^-?[0-9]+\.?[0-9]*$';

ALTER TABLE orders MODIFY sales DECIMAL(10,2);

ALTER TABLE orders MODIFY quantity DECIMAL(10,3);
ALTER TABLE orders MODIFY discount DECIMAL(10,3);
ALTER TABLE orders MODIFY profit DECIMAL(10,2);
ALTER TABLE orders MODIFY row_id INT;

SELECT * FROM orders LIMIT 5;

SELECT 
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

SELECT 
    region,
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(discount) * 100, 1) AS avg_discount_pct
FROM orders
GROUP BY region, category
ORDER BY region, total_profit DESC;

SELECT 
    category,
    ROUND(AVG(discount) * 100, 1) AS avg_discount_pct,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY category
ORDER BY avg_discount_pct DESC;

SELECT 
    customer_name,
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS orders_placed
FROM orders
GROUP BY customer_name, segment
ORDER BY total_sales DESC
LIMIT 10;

SELECT 
    customer_name,
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    RANK() OVER (PARTITION BY region ORDER BY SUM(sales) DESC) AS rank_in_region
FROM orders
GROUP BY customer_name, region
ORDER BY region, rank_in_region
LIMIT 20;


Superstore Sales Analysis
By Kenneth Sontangane

1. Sales by Region
SELECT 
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

2. Sales by Category and Region
SELECT 
    region,
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(discount) * 100, 1) AS avg_discount_pct
FROM orders
GROUP BY region, category
ORDER BY region, total_profit DESC;

3. Discount Impact on Profit
SELECT 
    category,
    ROUND(AVG(discount) * 100, 1) AS avg_discount_pct,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY category
ORDER BY avg_discount_pct DESC;

 4. Top 10 Customers by Revenue
SELECT 
    customer_name,
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS orders_placed
FROM orders
GROUP BY customer_name, segment
ORDER BY total_sales DESC
LIMIT 10;

5. Customer Rankings by Region
SELECT 
    customer_name,
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    RANK() OVER (PARTITION BY region ORDER BY SUM(sales) DESC) AS rank_in_region
FROM orders
GROUP BY customer_name, region
ORDER BY region, rank_in_region
LIMIT 20;











