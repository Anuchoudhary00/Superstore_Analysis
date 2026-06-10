CREATE DATABASE sales;
USE sales;

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;

DROP TABLE IF EXISTS superstore;

CREATE TABLE superstore (
    row_id INT,
    order_id VARCHAR(50),
    order_date VARCHAR(20),
    ship_date VARCHAR(20),
    ship_mode VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(100),
    product_name TEXT,
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2),
    total_sales DECIMAL(10,2),
    profit DECIMAL(10,2),
    profit_margin VARCHAR(20)
);

LOAD DATA LOCAL INFILE 'C:/Users/Anu Choudhary/Desktop/SuperStore.csv'
INTO TABLE superstore
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS Total_Rows
FROM superstore;

# Total Sales
SELECT SUM(total_sales) AS Total_Sales
FROM superstore;

# Total Profit
SELECT SUM(profit) AS Total_Profit
FROM superstore;

# Total Sales by Region
SELECT region,
       SUM(total_sales) AS Total_Sales
FROM superstore
GROUP BY region
ORDER BY Total_Sales DESC;

# Top 5 profitable products
SELECT product_name,
       SUM(total_sales) AS Total_Sales,
       SUM(profit) AS Total_Profit
FROM superstore
GROUP BY product_name
ORDER BY Total_Profit DESC
LIMIT 5;

# Monthly Sales Trend
SELECT MONTHNAME(STR_TO_DATE(order_date,'%d-%m-%Y')) AS Month_Name,
       SUM(total_sales) AS Total_Sales
FROM superstore
GROUP BY Month_Name,
         MONTH(STR_TO_DATE(order_date,'%d-%m-%Y'))
ORDER BY MONTH(STR_TO_DATE(order_date,'%d-%m-%Y'));

# Highest dicount impact on Profit
SELECT discount,
       COUNT(*) AS Orders,
       AVG(profit) AS Avg_Profit,
       SUM(profit) AS Total_Profit
FROM superstore
GROUP BY discount
ORDER BY discount;