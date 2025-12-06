# Query 1 — Total Sales & Total Profit
SELECT 
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore;

#Query 2 — Sales by Category
SELECT 
    Category, 
    SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

#Query 3 — Profit by Category
SELECT 
    Category, 
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;

#Query 4 — Top 10 Most Profitable Sub-Categories
SELECT 
    `Sub-Category`, 
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY `Sub-Category`
ORDER BY Total_Profit DESC
LIMIT 10;

# Query 5 — Loss-Making Sub-Categories
SELECT 
    `Sub-Category`,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY `Sub-Category`
HAVING Total_Profit < 0
ORDER BY Total_Profit ASC;

# Query 6 — Sales & Profit by Region
SELECT 
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;

# Query 7 — Sales by Ship Mode
SELECT 
    `Ship Mode`,
    COUNT(*) AS Orders_Count,
    SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Ship Mode`
ORDER BY Total_Sales DESC;

# Query 8 — Sales vs Discount Impact
SELECT 
    Discount,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Discount
ORDER BY Discount ASC;

# Query 9 — Most Profitable Cities (Top 10)
SELECT 
    City,
    State,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY City, State
ORDER BY Total_Profit DESC
LIMIT 10;

# Query 10 — Quantity Sold by Category
SELECT 
    Category,
    SUM(Quantity) AS Total_Units
FROM superstore
GROUP BY Category
ORDER BY Total_Units DESC;










































