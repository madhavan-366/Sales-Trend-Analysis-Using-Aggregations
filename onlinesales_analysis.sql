USE online_sales_db;
SHOW TABLES;
SELECT *
FROM orders
LIMIT 5;
SELECT 
    YEAR(`Date`) AS Year,
    MONTH(`Date`) AS Month
FROM orders
LIMIT 5;
SELECT 
    YEAR(`Date`) AS Year,
    MONTH(`Date`) AS Month,
    SUM(`Total Revenue`) AS MonthlyRevenue
FROM orders
GROUP BY YEAR(`Date`), MONTH(`Date`)
ORDER BY Year, Month;
SELECT 
    YEAR(`Date`) AS Year,
    MONTH(`Date`) AS Month,
    COUNT(DISTINCT `Transaction ID`) AS OrderVolume
FROM orders
GROUP BY YEAR(`Date`), MONTH(`Date`)
ORDER BY Year, Month;
SELECT 
    YEAR(`Date`) AS Year,
    MONTH(`Date`) AS Month,
    SUM(`Total Revenue`) AS MonthlyRevenue,
    COUNT(DISTINCT `Transaction ID`) AS OrderVolume
FROM orders
GROUP BY YEAR(`Date`), MONTH(`Date`)
ORDER BY Year, Month;
SELECT 
    YEAR(`Date`) AS Year,
    MONTH(`Date`) AS Month,
    SUM(`Total Revenue`) AS MonthlyRevenue,
    COUNT(DISTINCT `Transaction ID`) AS OrderVolume
FROM orders
WHERE YEAR(`Date`) = 2024
GROUP BY MONTH(`Date`)
ORDER BY Month;
SELECT 
    YEAR(`Date`) AS Year,
    MONTH(`Date`) AS Month,
    SUM(`Total Revenue`) AS MonthlyRevenue,
    COUNT(DISTINCT `Transaction ID`) AS OrderVolume
FROM orders
GROUP BY YEAR(`Date`), MONTH(`Date`)
ORDER BY MonthlyRevenue DESC
LIMIT 5;


