USE sales_db;
SHOW TABLES;
SELECT COUNT(*) FROM cleaned_order_details;
SELECT * FROM cleaned_order_details;
SHOW TABLES;
SELECT
    product_name,
    SUM(profit) AS Total_Profit
FROM cleaned_order_details
GROUP BY product_name
ORDER BY Total_Profit DESC
LIMIT 10;
SELECT
    customer_name,
    SUM(sales) AS Total_Sales
FROM cleaned_order_details
GROUP BY customer_name
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    region,
    SUM(sales) AS Total_Sales
FROM cleaned_order_details
GROUP BY region
ORDER BY Total_Sales DESC;
SELECT
    category,
    AVG(profit) AS Average_Profit
FROM cleaned_order_details
GROUP BY category
ORDER BY Average_Profit DESC;
SELECT
    category,
    AVG(discount) AS Average_Discount
FROM cleaned_order_details
GROUP BY category
ORDER BY Average_Discount DESC
LIMIT 1;
SELECT
    order_id,
    order_date,
    customer_name,
    product_name,
    category,
    sales,
    quantity,
    discount,
    profit
FROM cleaned_order_details
WHERE profit < 0;
SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    SUM(sales) AS Total_Sales
FROM cleaned_order_details
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Year, Month;
SELECT
    market,
    SUM(sales) AS Total_Revenue
FROM cleaned_order_details
GROUP BY market
ORDER BY Total_Revenue DESC;
SELECT
    sub_category,
    SUM(sales) AS Total_Sales,
    SUM(profit) AS Total_Profit
FROM cleaned_order_details
GROUP BY sub_category
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    ship_mode,
    COUNT(*) AS Total_Orders,
    SUM(sales) AS Total_Sales,
    SUM(profit) AS Total_Profit
FROM cleaned_order_details
GROUP BY ship_mode
ORDER BY Total_Orders DESC;
SELECT CURRENT_USER();
