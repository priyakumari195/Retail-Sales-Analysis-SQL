\# Retail Sales Analysis — Key Insights



\## 1. Project Overview


This document presents the key insights identified from the Retail Sales Analysis project using the `classicmodels` database.

The analysis focuses on six major areas:

\- KPI Analysis

\- Customer Analysis

\- Product Analysis

\- Employee Analysis

\- Office Analysis

\- Advanced Sales Analysis



The findings below are based on the results of the SQL queries performed in this project.


\---


\## 2. KPI Analysis

The KPI analysis provides an overview of the company's overall sales performance.


\### Key Findings


\- \*\*Total Sales:\*\* 9,604,190.61

\- \*\*Total Orders:\*\* 326

\- \*\*Total Customers:\*\* 98

\- \*\*Average Order Value:\*\* 29,460.71

\- \*\*Average Sales per Customer:\*\* 98,001.95

\- \*\*Total Quantity Sold:\*\* 105,516 units

\- \*\*Average Quantity per Order:\*\* Approximately 324 units

\- \*\*Highest Single Order Value:\*\* 67,392.85



\### Business Insights


1\. The company received 326 orders from 98 customers. This represents an average of approximately 3.33 orders per customer. Further customer analysis showed that 97 customers were repeat customers and only one was a one-time customer.

2\. The average order value of 29,460.71 provides a useful benchmark for understanding the revenue generated per transaction.

3\. The highest single order value of 67,392.85 was considerably higher than the average order value, showing that some transactions generated substantially more revenue than the typical order.

4\. Average sales per customer were 98,001.95, providing an overview of the revenue generated per customer.

5\. The company sold 105,516 product units, while the average order contained approximately 324 units. These metrics provide an overview of sales volume and order size.



\*\*Note:\*\* These KPIs measure sales revenue and quantity, not profit. Profitability cannot be determined from these figures alone because product costs and other expenses are not included in this analysis.



\---


\## 3. Customer Analysis

The customer analysis examines customer purchasing behaviour, revenue contribution, and repeat purchases.


\### Key Findings


\- \*\*Total Customers:\*\* 98

\- \*\*Repeat Customers:\*\* 97

\- \*\*One-time Customers:\*\* 1

\- \*\*Highest Revenue Customer:\*\* Euro+ Shopping Channel

\- \*\*Revenue from Highest Revenue Customer:\*\* 820,689.54

\- \*\*Orders by Highest Revenue Customer:\*\* 26

\- \*\*Revenue Contribution:\*\* Approximately 8.55% of total company sales



\### Business Insights


1\. Out of 98 customers, 97 were repeat customers, while only one customer placed a single order. This indicates that most customers made multiple purchases during the period covered by the dataset.

2\. Euro+ Shopping Channel was the highest revenue-generating customer, contributing 820,689.54 in sales through 26 orders.

3\. The highest revenue customer contributed approximately 8.55% of total company sales. This shows that an individual customer can make a meaningful contribution to overall revenue.

4\. The presence of repeat customers highlights the importance of maintaining existing customer relationships. At the same time, the company should not ignore one-time customers, as they may have the potential to become repeat customers.



\*\*Note:\*\* Repeat purchasing in this dataset describes historical behaviour. It does not guarantee that customers will continue purchasing in the future.



\---


\## 4. Product Analysis

The product analysis examines product performance based on revenue, quantity sold, and product line contribution.


\### Key Findings


\*\*Top 5 Products by Revenue\*\*


| Product                              |    Revenue |

| ------------------------------------ | ---------: |

| 1992 Ferrari 360 Spider red          | 276,839.98 |

| 2001 Ferrari Enzo                    | 190,755.86 |

| 1952 Alpine Renault 1300             | 190,017.96 |

| 2003 Harley-Davidson Eagle Drag Bike | 170,686.00 |

| 1968 Ford Mustang                    | 161,531.48 |



\*\*Top 5 Products by Quantity Sold\*\*


| Product                                 | Quantity |

| --------------------------------------- | -------: |

| 1992 Ferrari 360 Spider red             |    1,808 |

| 1937 Lincoln Berline                    |    1,111 |

| American Airlines: MD-11S               |    1,085 |

| 1941 Chevrolet Special Deluxe Cabriolet |    1,076 |

| 1930 Buick Marquette Phaeton            |    1,074 |



\*\*Revenue by Product Line\*\*


| Product Line     |      Revenue |

| ---------------- | -----------: |

| Classic Cars     | 3,853,922.49 |

| Vintage Cars     | 1,797,559.63 |

| Motorcycles      | 1,121,426.12 |

| Trucks and Buses | 1,024,113.57 |

| Planes           |   956,437.54 |

| Ships            |   663,998.34 |

| Trains           |   188,532.92 |



\### Business Insights


1\. The 1992 Ferrari 360 Spider red was the highest revenue-generating product, with 276,839.98 in revenue. It also ranked first in quantity sold, with 1,808 units.

2\. Classic Cars generated the highest revenue among all product lines, contributing 3,853,922.49 in sales.

3\. Trains generated the lowest product-line revenue, with 188,532.92. Management could investigate its demand and performance before making decisions about this product line.

4\. The rankings by revenue and quantity are different. This shows why both measures are important when evaluating product performance.

5\. A product with lower sales volume can still generate substantial revenue. Therefore, product performance should not be judged only by the number of units sold.



\*\*Note:\*\* Revenue does not represent profit. Product costs and other expenses would be required to evaluate actual product profitability.


\---



\## 5. Employee Analysis

The employee analysis evaluates sales performance, average sales per customer, average order value, and customer distribution.


\### Key Findings


\- \*\*Highest Total Sales:\*\* Employee 1370 generated 1,258,577.81, contributing approximately 13.10% of company sales.

\- \*\*Highest Average Sales per Customer:\*\* Employee 1165 recorded 180,255.09.

\- \*\*Highest Average Order Value:\*\* Employee 1501 recorded 33,277.13.

\- \*\*Highest Number of Managed Customers:\*\* Employee 1401 managed 10 customers.

\- Employee 1370 managed 7 customers, including Euro+ Shopping Channel, the company's highest revenue-generating customer.



\### Business Insights


1\. Employee 1370 generated the highest total sales, contributing approximately 13.10% of the company's overall revenue.

2\. Employee 1165 had the highest average sales per customer, at 180,255.09. This indicates a high average revenue contribution from the customers managed by this employee.

3\. Employee 1501 recorded the highest average order value of 33,277.13, even though this employee ranked fourth in total sales.

4\. Employee 1401 managed the highest number of customers, with 10 customers. However, managing more customers does not automatically result in the highest total revenue.

5\. Employee 1370 managed Euro+ Shopping Channel, which generated 820,689.54 in sales. This highlights the importance of maintaining relationships with high-revenue customers and reducing dependence on individual employees for important customer relationships.



\*\*Note:\*\* Employee performance should be evaluated using multiple measures, including total sales, average order value, and customer contribution. Sales revenue alone does not establish employee profitability or overall performance.



\---


\## 6. Office Analysis

The office analysis compares revenue, employee contribution, customer distribution, and customer performance across different office locations.


\### Key Findings


\*\*Revenue by Office\*\*


| Office | City          |      Revenue |

| ------ | ------------- | -----------: |

| 4      | Paris         | 3,083,761.58 |

| 7      | London        | 1,436,950.70 |

| 1      | San Francisco | 1,429,063.57 |

| 3      | NYC           | 1,157,589.72 |

| 6      | Sydney        | 1,147,176.35 |

| 2      | Boston        |   892,538.62 |

| 5      | Tokyo         |   457,110.07 |



\*\*Sales per Employee\*\*


| City          | Employees | Sales per Employee |

| ------------- | --------: | -----------------: |

| Paris         |         5 |         616,752.32 |

| London        |         2 |         718,475.35 |

| San Francisco |         6 |         238,177.26 |

|  NYC          |         2 |         578,794.86 |

| Sydney        |         4 |         286,794.09 |

| Boston        |         2 |         446,269.31 |

| Tokyo         |         2 |         228,555.04 |



\*\*Customers Managed by Office\*\*


| City          | Customers |

| ------------- | --------: |

| Paris         |        29 |

| London        |        17 |

| NYC           |        15 |

| San Francisco |        12 |

| Boston        |        12 |

| Sydney        |        10 |

| Tokyo         |         5 |



\*\*Office Revenue Contribution\*\*



| City          | Revenue Contribution |

| ------------- | -------------------: |

| Paris         |               32.11% |

| London        |               14.96% |

| San Francisco |               14.88% |

| NYC           |               12.05% |

| Sydney        |               11.94% |

| Boston        |                9.29% |

| Tokyo         |                4.76% |



\### Business Insights


1\. Paris generated the highest total revenue of 3,083,761.58, contributing 32.11% of total company sales.

2\. London had the highest average sales per employee, at 718,475.35. This shows that the office with the highest total revenue does not necessarily have the highest average revenue per employee.

3\. Paris managed 29 customers, while Tokyo managed only 5. Customer count could be one factor behind the difference in revenue, but order frequency and average order value should also be considered.

4\. Since Paris contributes 32.11% of company revenue, a significant decline in its sales could substantially affect the company's overall revenue.

5\. Tokyo generated the lowest office revenue and was classified as a low performer. Management should investigate customer demand, order volume, and other factors before deciding whether to invest more resources in the office.

6\. The top revenue-generating customers differ across offices. For example, Euro+ Shopping Channel leads in Paris, Mini Gifts Distributors Ltd. leads in San Francisco, and Dragon Souveniers, Ltd. leads in Tokyo. This highlights the importance of maintaining customer relationships across different locations.


\*\*Note:\*\* Sales per employee is an average based on office revenue divided by employee count. It does not account for differences in employee roles, working hours, or other factors. The high/low office classification is based on office revenue compared with the average revenue across offices, not on employee productivity.



\---


\## 7. Advanced Sales Analysis

The advanced analysis examines sales trends over time, customer revenue contribution, and product revenue contribution.


\### Key Findings


\*\*Yearly Sales Performance\*\*


| Year |  Total Sales | Year-over-Year Change |

| ---- | -----------: | --------------------: |

| 2003 | 3,317,348.39 |                     — |

| 2004 | 4,515,905.51 |               +36.13% |

| 2005 | 1,770,936.71 |               -60.78% |



\*\*Monthly Sales Performance\*\*


\- \*\*Highest Sales Month:\*\* November 2003, with 988,025.15.

\- October 2003 generated 514,336.21.

\- December 2003 generated 276,723.25.


\*\*Customer Revenue Contribution\*\*


\- Euro+ Shopping Channel generated 820,689.54, contributing approximately 8.55% of total company sales.

\- The top two customers together contributed approximately 14.71% of total company sales.


\*\*Product Revenue Contribution\*\*


\- 1992 Ferrari 360 Spider red generated 276,839.98.

\- This product contributed approximately 2.88% of total company sales.


\### Business Insights


1\. Total sales increased by 36.13% in 2004 compared with 2003, showing growth in yearly revenue.

2\. Sales declined by 60.78% in 2005 compared with 2004. Management should investigate the reasons behind this decline before drawing conclusions about business performance.

3\. November 2003 recorded the highest monthly sales, with 988,025.15. Management could investigate which products and customers contributed to this peak.

4\. Euro+ Shopping Channel was the highest revenue-generating customer, but its contribution was approximately 8.55% of total sales. The top two customers together contributed approximately 14.71%, showing that revenue was not dependent only on one customer.

5\. The highest revenue-generating product contributed approximately 2.88% of total company sales. This indicates that revenue was distributed across multiple products rather than being generated by a single product alone.


\*\*Note:\*\* Before comparing the 2005 yearly sales figure with previous years, management should verify whether the dataset contains a complete year of 2005 sales. Monthly peaks also do not establish seasonality on their own; further analysis across multiple years would be needed.


\---


\## 8. Overall Conclusion


The analysis provides an overview of the company's sales performance across customers, products, employees, offices, and time periods.

The company generated 9,604,190.61 in total sales and had a strong repeat-customer pattern, with 97 out of 98 customers placing multiple orders during the period covered by the dataset.

Classic Cars was the highest revenue-generating product line, while Paris was the highest revenue-generating office. Employee and office comparisons also showed that higher total revenue does not necessarily mean higher average sales per employee.

The analysis identified areas that may deserve further investigation, including the decline in 2005 sales, the difference in office performance, and the performance of lower-revenue product lines.

Overall, these findings provide a foundation for understanding the company's sales performance and identifying areas for further business investigation.





