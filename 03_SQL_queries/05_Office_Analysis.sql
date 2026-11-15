/*
==========================================
Retail Sales Analysis
File : 05_Office_Analysis.sql

Author : Priya Kumari
Database : classicmodels

Description:
Office Performance Analysis
Sales Performance Across Different Office Locations
Revenue Contribution, Employee Productivity and Office Rankings
==========================================
*/

-- Q1. Office Sales Performance
-- For each office, calculate its total sales revenue.
-- Return:  officeCode, city, country, total_sales
SELECT 
	OFC.officeCode,
    OFC.city,
    OFC.country,
    SUM(quantityOrdered * priceEach) AS total_Sales
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY officeCode , OFC.city, OFC.country
ORDER BY total_Sales DESC;


-- Q2. Office Sales Contribution
-- For each office, calculate its percentage contribution to total company sales.
-- Return: officeCode, city, total_sales, sales_percentage
-- Skills: CTE, aggregation, CROSS JOIN or window function, percentage calculation.
with sales AS
(
SELECT 
	OFC.officeCode,
    OFC.city,
    SUM(quantityOrdered * priceEach) AS total_Sales
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, OFC.city
),
company_Sales AS
(
SELECT
    SUM(total_sales) AS company_sales
FROM sales
)
SELECT 
   officeCode,
   city,
   total_sales,
   ROUND(
   (total_sales / company_sales) * 100 , 2) AS percentage_contribution
FROM sales
CROSS JOIN company_Sales
ORDER BY total_Sales DESC;


-- Q3. Office Customer Coverage
-- For each office, calculate the number of unique customers managed by employees in that office.
-- Return: officeCode, city, customer_count
-- Skills: COUNT(DISTINCT), JOINs, aggregation.
SELECT
    OFC.officecode,
    OFC.city,
    COUNT(DISTINCT(customerNumber)) as customer_count
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
GROUP BY OFC.officeCode, OFC.city;


-- Q4. Average Sales per Customer by Office
-- For each office, calculate the average sales generated per customer.
-- Return: officeCode, city, avg_sales_per_customer
-- Skills: multi-level aggregation, CTE.
WITH sales AS
(
SELECT 
	OFC.officeCode,
    OFC.city,
    C.customerNumber,
    SUM(quantityOrdered * priceEach) AS total_Sales
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, OFC.city,	C.customerNumber
)
SELECT 
    officeCode,
    city,
    AVG(total_Sales) AS avg_sales_per_customer
FROM sales
GROUP BY officeCode, city
;


-- Q5. Average Order Value by Office
-- Calculate the average order value for each office.
-- Return: officeCode, city, avg_order_value
-- Skills: order-level aggregation → office-level aggregation.
WITH order_details AS
(
SELECT 
	OFC.officeCode,
    OFC.city,
    O.orderNumber,
    SUM(quantityOrdered * priceEach) AS order_value
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, OFC.city, O.orderNumber
)
SELECT 
    officeCode,
    city,
    AVG(order_value) AS avg_order_value
FROM order_Details
GROUP BY officeCode, city
;


-- Q6. Offices Above Average Sales
-- Find offices whose total sales are above the average office sales.
-- Return: officeCode, city, total_sales
-- Skills: CTE, AVG(), aggregate comparison.
WITH sales_details AS
(
SELECT 
	OFC.officeCode,
    OFC.city,
    SUM(quantityOrdered * priceEach) AS total_Sales
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, OFC.city
),
avg_Details AS
(
SELECT 
    AVG(total_Sales) AS avg_sales
FROM sales_Details
)
SELECT
    officeCode,
    city,
    total_Sales
FROM sales_Details 
CROSS JOIN avg_details 
WHERE total_sales > avg_sales
ORDER BY total_sales DESC
;


-- Q7. Office Sales by Year
-- Calculate each office's sales revenue for each year.
-- Return: officeCode, city, sales_year, total_sales
-- Skills: YEAR(), GROUP BY, aggregation.
SELECT 
	OFC.officeCode,
    OFC.city,
    YEAR(O.orderDate) AS sales_year,
    SUM(quantityOrdered * priceEach) AS total_Sales
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, OFC.city, YEAR(O.orderDate)
ORDER BY OFC.officeCode, sales_year;


-- Q8. Office Year-over-Year Growth
-- Calculate the YoY percentage change in sales for each office. 
-- Return: officeCode, sales_year, current_year_sales, previous_year_sales, yoy_percentage_change
-- Skills: CTE, LAG(), PARTITION BY, percentage calculation.
WITH current_year_sales AS
(
SELECT 
	OFC.officeCode,
    OFC.city,
    YEAR(O.orderDate) AS sales_year,
    SUM(quantityOrdered * priceEach) AS current_year_Sales
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, OFC.city, YEAR(O.orderDate)
),
previous_year_sales AS
(
SELECT
    officeCode,
    sales_year,
    current_year_sales,
    LAG(current_year_sales) OVER(PARTITION BY officeCode ORDER BY sales_year) AS previous_year_sales
FROM current_year_sales
)
SELECT *,
	ROUND(((current_year_sales - previous_year_sales) / previous_year_sales) *100, 2) AS YOY_percentage_sales
FROM previous_year_sales
ORDER BY officeCode, sales_year
;


-- Q9. Offices With Declining Sales
-- Find offices where sales decreased compared with the previous year.
-- Return: officeCode, sales_year, current_year_sales, previous_year_sales
-- Skills: LAG(), CTE, filtering.
WITH current_year_sales AS
(
SELECT 
	OFC.officeCode,
    OFC.city,
    YEAR(O.orderDate) AS sales_year,
    SUM(quantityOrdered * priceEach) AS current_year_Sales
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, OFC.city, YEAR(O.orderDate)
),
previous_year_sales AS
(
SELECT
    officeCode,
    sales_year,
    current_year_sales,
    LAG(current_year_sales) OVER(PARTITION BY officeCode ORDER BY sales_year) AS previous_year_sales
FROM current_year_sales
)
SELECT * 
FROM previous_year_sales
WHERE current_year_sales < previous_year_sales
ORDER BY officeCode, sales_year
;


-- Q10. Top Customers by Office
-- Find the top 3 customers for each office based on sales.
-- Return: officeCode, city, customerNumber, customerName, total_sales, customer_rank
-- Skills: multi-level aggregation, RANK(), PARTITION BY.
WITH sales_details AS
(
SELECT 
	OFC.officeCode,
    OFC.city,
    C.customerNumber,
    C.customerName,
    SUM(quantityOrdered * priceEach) AS total_sales
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, OFC.city, C.customerNumber, C.customerName
),
Customer_rank AS
(
SELECT 
      officeCode,
      city,
      customerNumber,
      customerName,
      total_Sales,
      RANK() OVER(PARTITION BY officeCode ORDER BY total_sales DESC)  AS C_rank
FROM sales_details
)
SELECT *
FROM customer_rank
WHERE C_rank <= 3
ORDER BY officeCode, sales_year
;


-- Q11. High-Value Customers by Office
-- For each office, find customers whose sales are above the average customer sales for that office.
-- Return: officeCode, customerNumber, customerName, total_sales, average_office_customer_sales
-- Skills: multiple CTEs, employee → customer → office grain, JOIN.
WITH sales_details AS
(
SELECT 
	OFC.officeCode,
    OFC.city,
    C.customerNumber,
    C.customerName,
    SUM(quantityOrdered * priceEach) AS total_sales
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, OFC.city, C.customerNumber, C.customerName
),
average_details AS
(
SELECT
    officeCode,
    AVG(total_sales) AS average_customer_sales
FROM sales_details
GROUP BY officeCode
)
SELECT *
FROM sales_details AS T1
JOIN average_details AS T2
ON  T1.officeCode = T2.officeCode
WHERE total_sales > average_customer_sales
ORDER BY total_sales DESC;


-- Q12. Office Sales Ranking
-- Rank all offices by total sales.
-- Return: officeCode, city, total_sales, sales_rank, sales_percentage
-- Skills: RANK(), window SUM(), percentage contribution.
WITH sales_details AS
(
SELECT 
	OFC.officeCode,
    OFC.city,
    SUM(quantityOrdered * priceEach) AS total_sales
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, OFC.city
),
office_ranks AS
( 
SELECT
    officeCode,
    city,
    total_sales,
    SUM(total_sales) OVER() AS company_total_sales,
    RANK() OVER(ORDER BY total_sales DESC) AS sales_Rank
FROM sales_details
)
SELECT *,
      ROUND((total_sales / company_total_sales) * 100, 2)  AS sales_percentage
FROM office_ranks 
;

   
-- Q13. Office Customer Portfolio Concentration
-- For each office, determine what percentage of its total sales comes from its top 3 customers.
-- Return: officeCode, city, top_3_customer_sales, total_sales, top_3_sales_percentage
-- Skills: ranking + multi-level aggregation + percentage analysis.
WITH sales_details AS
(
SELECT 
	OFC.officeCode,
    OFC.city,
    C.customerNumber,
    SUM(quantityOrdered * priceEach) AS total_sales
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, OFC.city, C.customerNumber
),
customer_rank AS
(
SELECT
     officeCode,
     city,
     total_sales,
     ROW_NUMBER() OVER(PARTITION BY officeCode  ORDER BY total_sales DESC) AS C_RANK
FROM sales_details
),
top_3_sales AS
(
SELECT 
     officeCode,
     city,
     SUM(total_sales) AS top_3_customer_sales
FROM customer_rank
WHERE C_RANK <=3
GROUP BY officeCode, city
),
office_total_sales AS
(
SELECT
     officeCode,
     SUM(total_sales) AS total_office_sales
FROM sales_details
GROUP BY officeCode
)
SELECT
    T1.officeCode,
    T1.city,
    T2.total_office_sales AS total_sales,
    top_3_customer_sales,
    ROUND((top_3_customer_sales/ total_office_Sales) * 100,2) AS top_3_sales_percentage
FROM top_3_sales AS T1
JOIN office_total_sales AS T2
ON T1.officeCode = T2.officeCode
ORDER BY top_3_sales_percentage DESC;
    

-- Q14. Office Performance Classification
-- Classify offices based on their total sales:
-- Above average → High Performer
-- Equal to average → Average Performer
-- Below average → Low Performer
-- Return:  officeCode, city, total_sales, performance_classification
-- Skills: CTE, AVG(), CASE.
WITH sales_details AS
(
SELECT 
	OFC.officeCode,
    OFC.city,
    SUM(quantityOrdered * priceEach) AS total_sales
FROM offices AS OFC
JOIN employees as E 
    ON OFC.officeCode= E.officeCode
JOIN customers AS C
    ON E.employeeNumber = C.salesRepEmployeeNumber
JOIN orders AS O
    ON C.customerNumber= O.customerNumber
JOIN orderdetails AS OD
    ON O.orderNumber = OD.orderNumber
GROUP BY OFC.officeCode, city
),
average_details AS
(
SELECT 
    AVG(total_sales) AS average_sales
FROM sales_details
)
SELECT *,
    CASE
        WHEN total_sales > average_sales THEN "HIGH PERFORMER"
        WHEN total_sales = average_sales THEN "AVERAGE PERFORMER"
        WHEN total_sales < average_sales THEN "LOW PERFORMER"
	END AS performance_classification
FROM sales_details 
CROSS JOIN average_details;


-- Q15. Office Sales vs Employee Count
-- Compare each office's sales performance with the number of employees working there.
-- Return:  officeCode, city, employee_count, total_sales, sales_per_employee
-- Skills: multi-level aggregation, COUNT(DISTINCT), business metrics.
-- Q15. Office Sales vs Employee Count
WITH office_sales AS
(
    SELECT
        OFC.officeCode,
        OFC.city,
        SUM(OD.quantityOrdered * OD.priceEach) AS total_sales
    FROM offices AS OFC
    JOIN employees AS E
        ON OFC.officeCode = E.officeCode
    JOIN customers AS C
        ON E.employeeNumber = C.salesRepEmployeeNumber
    JOIN orders AS ORD
        ON C.customerNumber = ORD.customerNumber
    JOIN orderdetails AS OD
        ON ORD.orderNumber = OD.orderNumber
    GROUP BY OFC.officeCode, OFC.city
),
employee_counts AS
(
    SELECT
        officeCode,
        COUNT(*) AS employee_count
    FROM employees
    GROUP BY officeCode
)
SELECT
    EC.officeCode,
    OS.city,
    EC.employee_count,
    OS.total_sales,
    ROUND(OS.total_sales / EC.employee_count, 2) AS sales_per_employee
FROM employee_counts AS EC
JOIN office_sales AS OS
    ON EC.officeCode = OS.officeCode
ORDER BY OS.total_sales DESC;
