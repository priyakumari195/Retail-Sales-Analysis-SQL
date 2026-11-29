# 📊 Retail Sales Analysis using SQL

## Project Overview

This project analyzes the sales performance of ClassicModels using MySQL.

The objective is to explore historical sales data, identify business trends, and understand performance across different areas of the business.

The analysis focuses on:

- Sales Performance
- Customer Analysis
- Product Performance
- Employee Performance
- Office Performance
- Advanced Sales Analysis

This project demonstrates practical SQL skills used in data analytics and business decision-making.

---

## Business Problem

ClassicModels wants to understand its sales performance and identify areas that require further investigation or improvement.

The analysis addresses questions such as:

- How is the company performing in terms of revenue and orders?
- Which customers contribute the most to sales?
- Which products and product lines generate the highest revenue?
- How do employees perform across different sales metrics?
- Which offices contribute the most to company revenue?
- How has sales performance changed over time?

---

## Dataset

**Database Used:** ClassicModels  
**Database Platform:** MySQL

### Tables Used

- Customers
- Orders
- OrderDetails
- Products
- Employees
- Offices
- Payments

---

## Tools Used

- MySQL
- MySQL Workbench
- Git and GitHub

---

## SQL Concepts Used

- SELECT
- WHERE
- GROUP BY
- HAVING
- JOINS
- Aggregate Functions
- Common Table Expressions (CTEs)
- Window Functions
- RANK()
- DENSE_RANK()
- ROW_NUMBER()
- Running Totals
- Percentage Contribution
- CASE WHEN

---

## Analysis Performed

### 1. KPI Analysis
Analyzed overall business performance using key metrics such as total sales, total orders, total customers, average order value, and quantity sold.

### 2. Customer Analysis
Identified top revenue-generating customers, customer order frequency, and repeat versus one-time customers.

### 3. Product Analysis
Analyzed top-performing products by revenue and quantity, along with revenue contribution by product line.

### 4. Employee Analysis
Compared employee performance using total sales, average sales per customer, average order value, and customer assignments.

### 5. Office Analysis
Compared office revenue, customer distribution, sales per employee, and office-level performance.

### 6. Advanced Sales Analysis
Explored yearly and monthly sales trends, customer revenue contribution, product revenue contribution, and ranking-based analysis.

---

## Key Findings

- Total company revenue was approximately **$9.60 million** across 326 orders.
- The company had 98 customers, of whom 97 were repeat customers.
- The **1992 Ferrari 360 Spider red** generated the highest product revenue and also ranked first in quantity sold.
- **Classic Cars** was the highest-revenue product line.
- Employee 1370 generated the highest total sales among employees.
- Paris generated the highest office revenue, contributing approximately 32.11% of total company sales.
- November 2003 recorded the highest monthly sales in the analyzed period.
- Sales increased by approximately 36.13% in 2004 compared with 2003. The 2005 decline should be interpreted after checking whether the dataset covers a complete year.

---

## Business Recommendations

- Strengthen relationships with repeat and high-revenue customers.
- Investigate the decline in sales recorded in 2005.
- Review the performance of lower-revenue product lines before making product decisions.
- Investigate the factors behind lower-revenue office performance.
- Reduce dependency on key customer relationships by strengthening account management across employees and offices.

---

## Project Structure

```text
Retail-Sales-Analysis-SQL/
│
├── README.md
├── 01_project_overview/
├── 02_database/
├── 03_SQL_queries/
├── 04_insights/
├── 05_recommendations/
└── 06_Screenshots/
```

---

## Project Status

- SQL Analysis: Completed
- Business Insights: Completed
- Business Recommendations: Completed
- README Documentation: Finalized