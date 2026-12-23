-- E-commerce sales: 10 business questions (table: online_retail, clean rows only)
-- Q1 Total revenue, orders, customers
SELECT SUM(Quantity*UnitPrice) AS revenue, COUNT(DISTINCT InvoiceNo) AS orders, COUNT(DISTINCT CustomerID) AS customers FROM online_retail WHERE Quantity>0 AND UnitPrice>0 AND InvoiceNo NOT LIKE 'C%';
-- Q2 Monthly revenue and average order value
SELECT DATE_FORMAT(InvoiceDate,'%Y-%m') AS month, SUM(Quantity*UnitPrice) AS revenue, SUM(Quantity*UnitPrice)/COUNT(DISTINCT InvoiceNo) AS aov FROM online_retail GROUP BY month ORDER BY month;
-- Q3 Top 10 countries by revenue with share
SELECT Country, SUM(Quantity*UnitPrice) AS revenue, 100*SUM(Quantity*UnitPrice)/SUM(SUM(Quantity*UnitPrice)) OVER () AS share_pct FROM online_retail GROUP BY Country ORDER BY revenue DESC LIMIT 10;
-- Q4 Top 10 products by revenue
SELECT StockCode, Description, SUM(Quantity*UnitPrice) AS revenue, SUM(Quantity) AS units FROM online_retail GROUP BY StockCode, Description ORDER BY revenue DESC LIMIT 10;
-- Q5 Repeat customer rate
SELECT 100*AVG(orders>1) AS repeat_pct FROM (SELECT CustomerID, COUNT(DISTINCT InvoiceNo) AS orders FROM online_retail WHERE CustomerID IS NOT NULL GROUP BY CustomerID) c;
-- Q6 Top 10 customers by revenue
SELECT CustomerID, SUM(Quantity*UnitPrice) AS revenue, COUNT(DISTINCT InvoiceNo) AS orders FROM online_retail WHERE CustomerID IS NOT NULL GROUP BY CustomerID ORDER BY revenue DESC LIMIT 10;
-- Q7 Cancellation rate
SELECT 100*AVG(InvoiceNo LIKE 'C%') AS cancel_line_pct FROM online_retail_raw;
-- Q8 Revenue by day of week
SELECT DAYNAME(InvoiceDate) AS weekday, SUM(Quantity*UnitPrice) AS revenue FROM online_retail GROUP BY weekday ORDER BY revenue DESC;
-- Q9 Missing customer ID share
SELECT 100*AVG(CustomerID IS NULL) AS missing_customer_pct FROM online_retail;
-- Q10 Best month per year using window function
SELECT month, revenue FROM (SELECT DATE_FORMAT(InvoiceDate,'%Y-%m') AS month, SUM(Quantity*UnitPrice) AS revenue, RANK() OVER (PARTITION BY YEAR(InvoiceDate) ORDER BY SUM(Quantity*UnitPrice) DESC) AS rnk FROM online_retail GROUP BY month) m WHERE rnk=1;
