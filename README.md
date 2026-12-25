
# ShopSmart – E-Commerce Sales & Customer Analysis Using MySQL

## Project Overview

ShopSmart is an SQL-based E-Commerce Data Analyst portfolio project. It explores customer behaviour, sales performance, product performance, payments, and returns using MySQL 8.0.

The project uses a synthetic dataset to simulate an e-commerce business and demonstrate practical SQL analytics skills.

## Objectives

- Analyse overall sales and revenue.
- Identify top revenue-generating customers.
- Evaluate product and category performance.
- Understand monthly and quarterly sales trends.
- Analyse payment statuses and product returns.
- Practise advanced SQL queries and query optimization.

## Tools & Technologies

- MySQL 8.0
- MySQL Workbench
- SQL

## Database Structure

The project contains six relational tables:

1. Customers
2. Products
3. Orders
4. Order_Items
5. Payments
6. Returns

## Dataset Overview

| Table | Records |
|---|---:|
| Customers | 300 |
| Products | 100 |
| Orders | 1,000 |
| Order Items | 2,000 |
| Payments | 1,000 |
| Returns | 100 |

**Total records: 4,500**

## SQL Concepts Practised

- DDL, DML and DQL
- Primary keys and foreign keys
- Constraints
- Joins
- Aggregate functions
- Subqueries
- CASE WHEN
- CTEs
- Window functions: LAG, LEAD, RANK, DENSE_RANK and ROW_NUMBER
- GROUP BY and HAVING
- Date functions
- EXPLAIN and index analysis

## Key Business Findings

- Total orders: 1,000
- Successful payments: 900
- Successful payment revenue: ₹12,05,06,500
- Delivered orders: 850 (85%)
- Cancelled orders: 50 (5%)
- Highest monthly revenue: August
- Highest quarterly revenue: Q3
- Highest revenue-generating product: Laptop Model 100
- Electronics generated more revenue than Accessories.
- Both product categories had an estimated gross profit margin of 25%.

## Important Dataset Limitations

- All records are synthetic sample data, not actual business transactions.
- The generated customer-order pattern causes all 270 customers with successful payments to appear as repeat customers.
- Returns are not linked to a specific order-item ID, limiting precise item-level return analysis.
- Estimated gross profit excludes returns, operating expenses and other business costs.

## Project Outcome

This project provided hands-on experience in relational database management, data exploration, data cleaning checks, business analysis, advanced SQL and query optimization.

It demonstrates how SQL can be used to transform raw transactional data into meaningful business insights.
