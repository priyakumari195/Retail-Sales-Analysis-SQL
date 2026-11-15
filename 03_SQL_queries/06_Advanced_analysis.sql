/*
==========================================
Retail Sales Analysis
File : 06_Advanced_analysis.sql

Author : Priya Kumari
Database : classicmodels

Description:
Advanced Sales Analysis
Customer, Product, Employee and Office Performance
Sales Trends, Rankings and Revenue Concentration
==========================================
*/


-- Section A — Ranking and Top Performers

-- 01. Business question: Find the top 5 customers by total sales revenue across the entire business.
SELECT 
    C.customerNumber,
    customerName,
    SUM(quantityOrdered * priceEach) AS sales_revenue
FROM customers AS C
JOIN orders AS O
    ON C.customerNumber = O.customerNumber
JOIN orderdetails AS OD
	ON O.orderNumber = OD.orderNumber
GROUP BY customerNumber, customerName
ORDER BY sales_revenue DESC
LIMIT 5;


-- Q2. Top 3 Products in Each Product Line
-- Rank products by total sales revenue within each product line. Return the top 3 products per line.
WITH sales_details AS
(
SELECT
    P.productCode,
    productline,
    productName,
    SUM(quantityOrdered * priceEach) AS total_sales
FROM products AS P
JOIN orderdetails AS OD
    ON P.productCode= OD.productCode		
GROUP BY productCode, productLine
),
P_rank AS
(
SELECT
    productCode,
    productline,
    productName,
    total_sales,
	ROW_NUMBER() OVER(PARTITION BY productLine ORDER  BY total_sales DESC, productCode) AS product_rank
FROM sales_details
)
SELECT *
FROM P_rank
WHERE product_rank <= 3;


-- Q3. Employee Sales Ranking
-- Rank sales representatives by total sales revenue, from highest to lowest. Show employee number, name, office, and revenue.
WITH sales_Details AS
(
SELECT
	employeeNumber,
    firstName,
    officeCode,
    SUM(quantityOrdered * priceEach) AS sales_revenue
FROM employees AS E
JOIN customers AS C
	ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
	ON C.customerNumber = O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY employeeNumber, officeCode, firstName
)
SELECT *,
    RANK() OVER(ORDER BY sales_revenue DESC) AS EMP_RANK
FROM sales_details;



-- Q4. Customer Ranking Within Each Country
-- Rank customers within each country by total sales revenue. Show country, customer name, revenue, and rank.
WITH sales_details AS
(
SELECT 
    C.customerNumber,
    customerName,
    country,
    SUM(quantityOrdered * priceEach) AS revenue
FROM customers AS C
JOIN orders AS O
    ON C.customerNumber = O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY C.customerNumber, customerName, country
)
SELECT *,
    RANK() OVER(PARTITION BY country ORDER BY revenue DESC) AS C_RANK
FROM sales_details;

-- Section B — Sales Trends and Growth

-- Q5. Year-over-Year Sales Growth
-- Calculate annual revenue, previous year's revenue, the absolute change, and percentage growth for each year.
WITH current_year_sales AS
(
SELECT
	YEAR(orderDate) AS sales_year,
    SUM(quantityOrdered * priceEach) AS current_year_sales
FROM customers AS C
JOIN orders AS O
    ON C.customerNumber = O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY YEAR(orderDate)
),
previous_year_sales AS
(
SELECT 
    sales_year,
    current_year_sales,
    LAG(current_year_sales) OVER (ORDER  BY sales_year ) AS previous_year_sales
FROM current_year_Sales
),
requirement AS
(
SELECT
    sales_year,
    current_year_sales,
    previous_year_sales,
    (current_year_sales - previous_year_sales) as absolute_change,
	ROUND(((current_year_sales - previous_year_sales) / NULLIF(previous_year_sales,0)) *100, 2) AS YOY_percentage_growth
FROM previous_year_sales
)
SELECT *
FROM requirement
ORDER BY sales_year;
    

-- Q6. Monthly Sales Trend
-- Calculate total revenue for each month and show the previous month's revenue using LAG().

WITH current_month_sales AS
(
SELECT
	MONTH(orderDate) AS sales_month,
    YEAR(orderDate) AS sales_year,
    SUM(quantityOrdered * priceEach) AS current_month_sales
FROM customers AS C
JOIN orders AS O
    ON C.customerNumber = O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY MONTH(orderDate), YEAR(orderDate)
),
previous_month_sales AS
(
SELECT 
    sales_year,
    sales_month,
    current_month_sales,
    LAG(current_month_sales) OVER (ORDER  BY sales_year, sales_month ) AS previous_month_sales
FROM current_month_Sales
)
SELECT *,
    (current_month_sales - previous_month_sales) as absolute_change
FROM previous_month_sales
ORDER BY sales_year , sales_month ;


-- Q7. Office-Level Year-over-Year Growth
-- For each office and year, calculate revenue, previous year's revenue, and percentage growth.
WITH current_year_sales AS
(
SELECT 
	OFC.officeCode,
    YEAR(O.orderDate) AS sales_year,
    SUM(quantityOrdered * priceEach) AS current_year_revenue
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, YEAR(O.orderDate)
),
previous_year_sales AS
(
SELECT
    officeCode,
    sales_year,
    current_year_revenue,
    LAG(current_year_revenue) OVER(PARTITION BY officeCode ORDER BY sales_year) AS previous_year_revenue
FROM current_year_sales
)
SELECT *,
	ROUND(((current_year_revenue - previous_year_revenue) /NULLIF( previous_year_revenue,0)) *100, 2) AS percentage_growth
FROM previous_year_sales
ORDER BY officeCode, sales_year
;


-- Q8. Running Total of Monthly Revenue
-- Calculate monthly revenue and its cumulative running total over time.
WITH monthly_sales AS
(
SELECT
	MONTH(orderDate) AS sales_month,
	YEAR(orderDate) AS sales_year,
	SUM(quantityOrdered * priceEach) AS monthly_revenue
FROM customers AS C
JOIN orders AS O
	ON C.customerNumber = O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY MONTH(orderDate), YEAR(orderDate)
)
SELECT
    sales_year,
    sales_month,
    monthly_revenue,
    SUM(monthly_revenue) OVER(ORDER BY sales_year, sales_month ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM monthly_sales;
    


-- Section C — Customer and Product Insights

-- Q9. High-Value Customers
-- Find customers whose total sales revenue is greater than the average revenue per customer across the business.
WITH sales AS
(
SELECT
    C.customerNumber,
    customerName,
    SUM(quantityOrdered * priceEach) AS total_sales
FROM customers AS C
JOIN orders AS O
    ON C.customerNumber = O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY C.customerNumber
), 
average_sales AS
(
SELECT
    AVG(total_sales) as average
FROM sales
)
SELECT *
FROM sales
CROSS JOIN average_sales 
WHERE total_sales > average;


-- Q10. Customers with Declining Purchases
-- Identify customers whose latest order value is lower than their previous order value.
with order_details AS
(
SELECT
    C.customerNumber,
    orderDate,
    O.orderNumber,
    SUM(quantityOrdered * priceEach) AS current_order_value
FROM customerS AS C
JOIN orders AS O
    ON C.customerNumber = O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY C.customerNumber, O.orderNumber, orderDate
),
previous_order_value AS
(
SELECT
    customerNumber,
    orderNumber,
    orderDate,
    current_order_value,
    LAG(current_order_value) OVER(PARTITION BY customerNumber ORDER BY orderDate ) AS previous_order_value,
    ROW_NUMBER() OVER(PARTITION BY customerNumber ORDER BY orderDate DESC) AS latest_orders
FROM order_details
)
SELECT * 
FROM previous_order_value
WHERE current_order_Value < previous_order_value
AND latest_orders = 1 
;

-- Q11. Product Revenue Contribution
-- Calculate each product's revenue and its percentage contribution to total company revenue.
WITH product_Sales AS
(
SELECT 
   od.productCode,
   productName,
   SUM(quantityOrdered * priceEach) AS product_revenue
FROM orderDetails AS od
JOIN products AS p
ON od.productCode = p.productCode
GROUP BY od.productCode, p.productLine, p.productName
)
SELECT 
    productName,
    product_revenue,
	ROUND((product_revenue/ SUM(product_revenue) OVER() )* 100,2 )AS percentage_contribution
FROM  product_sales
ORDER BY product_revenue DESC;


              
-- Q12. Product Line Performance
-- Compare each product line's total revenue with the average revenue per product line. Identify product lines above that average.
WITH sales_details AS
(
SELECT 
    productline,
    SUM(quantityOrdered * priceEach) AS total_revenue
FROM orderdetails AS OD
JOIN products AS P 
	ON OD.productCode = P.productCode
GROUP BY productLine
),
average_details AS
(
SELECT
    productline,
    total_revenue,
    AVG(total_revenue) OVER() AS average_revenue
FROM sales_details
)
SELECT *
FROM average_details
WHERE total_revenue > average_revenue
ORDER BY total_revenue DESC;



-- Section D — Business Performance and Advanced SQL

-- Q13. Employee Sales Compared with Office Average
-- Calculate each employee's total sales and compare it with the average employee sales for their office.
WITH employee_details AS
(
SELECT
	employeeNumber,
    firstName,
	officeCode,
	SUM(quantityOrdered * priceEach) AS  total_sales
FROM employees AS E
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber = O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY employeeNumber, officeCode,firstName
),
average_details AS
(
SELECT
    employeeNumber,
    firstName,
    officeCode,
    total_sales,
	AVG(total_sales) OVER(PARTITION BY officeCode ) AS average_sales
FROM employee_details
)
SELECT *
FROM average_details 
WHERE total_Sales > average_sales
ORDER BY total_sales DESC;
    
-- Q14. Customers Above Their Country's Average
-- Find customers whose total revenue exceeds the average customer revenue in their country.
WITH customer_details AS
(
SELECT
	C.customerNumber,
    customerName,
	country,
	SUM(quantityOrdered * priceEach) AS total_revenue
FROM customers AS C
JOIN orders AS O
	ON C.customerNumber = O.customerNumber
JOIN orderdetails AS OD
	ON O.orderNumber = OD.orderNumber
GROUP BY  C.customerNumber, customerName, country
),
average_Details AS
(
SELECT 
    customerNumber,
    customerName,
    country,
    total_revenue,
    AVG(total_revenue) OVER(PARTITION BY country) AS average_revenue
FROM customer_details
)
SELECT *
FROM average_details 
WHERE total_revenue > average_revenue
ORDER BY total_revenue DESC;

-- Q15. Sales Concentration Analysis
-- Rank customers by revenue and calculate each customer's cumulative percentage of total revenue to identify how much revenue is generated by the top customers.
WITH customer_details AS
(
SELECT 
    C.customerNumber, 
    customerName,
    SUM(quantityOrdered * priceEach) AS customer_revenue
FROM customers AS C
JOIN orders AS O
    ON C.customerNumber = O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY C.customerNumber, customerName
),
rank_details AS
(
SELECT
	customerNumber,
    customerName,
    customer_revenue,
    ROW_NUMBER() OVER(ORDER BY customer_revenue DESC, customerNumber) AS customer_revenue_rank,
    SUM(customer_revenue) OVER() AS total_revenue,
    SUM(customer_revenue) OVER(ORDER BY customer_revenue DESC) AS cumulative_revenue
FROM customer_details
)
SELECT *,
	ROUND(((cumulative_revenue / total_revenue  ) *100),2) AS 	cumulative_revenue_percentage
FROM rank_details
;