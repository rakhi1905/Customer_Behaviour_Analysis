
USE shopping_data;
USE shopping_data;
SHOW TABLES;
USE shopping_data;
SHOW TABLES;
SELECT SUM(`Purchase Amount (USD)`) AS total_revenue
FROM customer;
SELECT `Item Purchased`, COUNT(*) AS total_orders
FROM customer
GROUP BY `Item Purchased`
ORDER BY total_orders DESC
LIMIT 5;
SELECT Category, SUM(`Purchase Amount (USD)`) AS revenue
FROM customer
GROUP BY Category
ORDER BY revenue DESC;
SELECT Gender, SUM(`Purchase Amount (USD)`) AS total_spent
FROM customer
GROUP BY Gender;
SELECT Location, COUNT(*) AS total_orders
FROM customer
GROUP BY Location
ORDER BY total_orders DESC
LIMIT 5;
SELECT Season, SUM(`Purchase Amount (USD)`) AS revenue
FROM customer
GROUP BY Season
ORDER BY revenue DESC;
SELECT `Payment Method`, COUNT(*) AS total_orders
FROM customer
GROUP BY `Payment Method`
ORDER BY total_orders DESC
LIMIT 5;
SELECT `Subscription Status`, 
       AVG(`Purchase Amount (USD)`) AS avg_spending
FROM customer
GROUP BY `Subscription Status`;
SELECT `Discount Applied`, 
       SUM(`Purchase Amount (USD)`) AS revenue
FROM customer
GROUP BY `Discount Applied`;
SELECT 
    `Customer ID`,
    SUM(`Purchase Amount (USD)`) AS total_spent
FROM customer
GROUP BY `Customer ID`
ORDER BY total_spent DESC
LIMIT 10;
SELECT 
    `Customer ID`,
    SUM(`Purchase Amount (USD)`) AS total_spent,
    RANK() OVER (ORDER BY SUM(`Purchase Amount (USD)`) DESC) AS rank_no
FROM customer
GROUP BY `Customer ID`
LIMIT 10;