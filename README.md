# Retail Sales Analysis Using SQL

## Project Overview
This project focuses on analysing retail business data using MySQL to uncover insights into sales performance, customer spending, product popularity, and monthly revenue.

The project uses relational tables and SQL queries to explore business data and answer practical business questions.

## Tools Used
- MySQL
- SQL
- OneCompiler (for query execution)
- VS Code (for writing and organising SQL scripts)

## Database Structure

The project consists of three tables:

| Table | Description |
|---|---|
| Customers | Customer ID, name, and city |
| Products | Product ID, name, category, and price |
| Orders | Order ID, customer ID, product ID, quantity, and order date |

## SQL Concepts Covered
- SELECT, WHERE, DISTINCT
- ORDER BY and GROUP BY
- Aggregate functions (SUM, COUNT)
- INNER JOIN and LEFT JOIN
- Primary Keys and Foreign Keys
- MONTH() function
- LIMIT

## Business Questions Explored
1. What is the total revenue generated?
2. Which products generate the highest revenue?
3. Which product category performs best?
4. Which month generates the highest revenue?
5. How much does each customer spend?
6. How many orders does each customer place?
7. Which products have the highest sales volume?
8. Who are the top 3 spending customers?
9. Which customers have not placed any orders?
10. What is the average order value?

## Key Learnings
- Working with relational databases.
- Combining data from multiple tables using JOINs.
- Calculating business metrics using aggregate functions.
- Grouping and analysing sales data.
- Translating business questions into SQL queries.

## Project Structure

```text
retail-sales-analysis-sql/
│
├── dataset/
│   └── sample_data.sql
│
├── queries/
│   ├── table_creation.sql
│   ├── data_insertion.sql
│   └── business_analysis.sql
│
└── README.md
```

## Conclusion
This project provided practical experience in using SQL for business data analysis, transforming raw transactional data into meaningful business insights.
