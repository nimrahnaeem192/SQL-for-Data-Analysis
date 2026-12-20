# SQL for Data Analysis

## Project Overview

This repository contains my hands-on SQL practice as part of my Data Analysis learning journey.

I started with basic SQL queries and gradually moved towards more advanced concepts used in data analysis. The main purpose was to understand how to retrieve, filter, organize, combine, and analyze data stored in relational databases.

Instead of just learning SQL syntax, I practiced these concepts using different tables and datasets.

## Tools & Technologies

- Microsoft SQL Server
- SQL (T-SQL)
- SQL Server Management Studio (SSMS)

## What I Learned & Practiced

### Day 1–3: SQL Fundamentals

Started with the basic operations required to work with relational databases.

- CREATE TABLE and DROP TABLE
- INSERT INTO
- SELECT and SELECT *
- WHERE for filtering records
- ORDER BY (Ascending and Descending)
- DISTINCT
- Aggregate Functions:
  - SUM()
  - COUNT()
  - AVG()
- GROUP BY
- HAVING

**Practical work:** Created Customers and Orders tables and practiced retrieving customer information, calculating total sales, counting orders, and finding customer spending.

### Day 4–5: SQL Joins

Learned how to combine information from multiple tables using different types of joins.

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN

**Practical work:** Connected Customers and Orders tables using CustomerID to retrieve customer names along with their order amounts.

### Day 6: Subqueries

Practiced writing queries inside other queries to perform more detailed analysis.

- Subqueries with IN
- Nested Subqueries
- Scalar Subqueries
- Correlated Subqueries
- Subqueries in the FROM clause

**Practical work:** Identified customers with orders above the average order amount and calculated total spending for individual customers.

### Day 7: Set Operators

Learned how to combine results from multiple SELECT statements.

- UNION
- UNION ALL

**Practical work:** Created TechClub and SportsClub tables and combined student information to understand the difference between UNION and UNION ALL.

### Day 8: String & Date Functions

Explored built-in SQL functions for working with text and dates.

**String Functions:**
- UPPER()
- LOWER()
- CONCAT()
- TRIM()
- LEN()
- SUBSTRING()
- REPLACE()

**Date Functions:**
- GETDATE()
- YEAR()
- MONTH()
- DAY()
- DATEADD()
- DATEDIFF()
- FORMAT()

**Practical work:** Created an EmployeeData table and practiced formatting employee names, modifying text, extracting email information, and working with joining dates.

### Day 9: NULL Handling & Conditional Logic

Learned how to handle missing values and apply conditions inside SQL queries.

- COALESCE()
- CASE WHEN
- ELSE

**Practical work:** Created a StoreSales table containing product sales information and NULL values. Used COALESCE() to handle missing amounts and CASE WHEN to categorize sales.

### Day 10: Window Functions

Started working with window functions to perform calculations and ranking without grouping records into a single row.

- ROW_NUMBER()
- OVER()
- ORDER BY inside window functions

**Practical work:** Ranked products based on their total sales amount and retrieved the top five records.

## Key Learning Outcomes

Through this practice, I developed an understanding of:

- Retrieving and filtering data from relational databases.
- Performing calculations using aggregate functions.
- Combining multiple tables using joins.
- Writing nested queries for complex data retrieval.
- Cleaning and formatting text and date values.
- Handling NULL values.
- Applying conditional logic using CASE WHEN.
- Ranking records using window functions.

## Conclusion

SQL is an important part of data analysis because it allows us to work directly with data stored in databases.

This practice helped me build a foundation in SQL and understand how different SQL concepts can be used to retrieve information, perform calculations, and extract meaningful insights from data.

I will continue improving my SQL skills by working on more complex queries and real-world data analysis projects.
