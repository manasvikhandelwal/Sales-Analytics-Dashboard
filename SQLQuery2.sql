CREATE DATABASE GlobalSuperstore;

USE GlobalSuperstore;
DROP TABLE IF EXISTS Orders;

SELECT TOP 10 * FROM dbo.superstore;

SELECT ROUND(SUM(Sales),2) AS TotalSales
FROM dbo.superstore;

SELECT ROUND(SUM(Profit),2) AS TotalProfit
FROM dbo.superstore;

SELECT TOP 10 Country,
       ROUND(SUM(Sales),2) AS Sales
FROM dbo.superstore
GROUP BY Country
ORDER BY Sales DESC;


SELECT Category,
       ROUND(SUM(Profit),2) AS Profit
FROM dbo.superstore
GROUP BY Category
ORDER BY Profit DESC;

SELECT 
    YEAR(Order_Date) AS Year,
    MONTH(Order_Date) AS Month,
    ROUND(SUM(Sales),2) AS Sales
FROM dbo.superstore
GROUP BY YEAR(Order_Date),
         MONTH(Order_Date)
ORDER BY Year, Month;

SELECT TOP 10 Product_Name,
       ROUND(SUM(Sales),2) AS Sales
FROM dbo.superstore
GROUP BY Product_Name
ORDER BY Sales DESC;

