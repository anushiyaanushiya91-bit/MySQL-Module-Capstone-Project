# MySQL-Module-Capstone-Project# E-Learning Platform Purchase Analysis using MySQL

## Project Overview
This project focuses on analyzing an E-Learning platform's course purchase data using MySQL. The objective is to understand learner purchasing behaviour, course popularity, revenue generation, and course category performance through SQL queries.

## Database Description
The project uses a relational database named `elearning_analytics` with three tables:

- **learners:** Stores learner ID, full name, and country.
- **courses:** Stores course ID, course name, category, and unit price.
- **purchases:** Stores purchase ID, learner ID, course ID, quantity, and purchase date.

## Tools Used
- MySQL
- MySQL Workbench

## SQL Concepts Covered
- Database and table creation
- Primary Key and Foreign Key
- INSERT statements
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- GROUP BY and ORDER BY
- Aggregate functions (SUM, COUNT)
- HAVING clause
- DISTINCT
- COALESCE
- LIMIT
- Revenue calculations

## Analysis Performed
1. Combined learner, purchase, and course details using JOIN operations.
2. Calculated total spending for each learner.
3. Identified the top 3 most purchased courses.
4. Analyzed total revenue and unique learners by course category.
5. Identified learners who purchased courses from multiple categories.
6. Found courses that have not been purchased.

## Key Learning Outcomes
- Practiced relational database design.
- Applied SQL joins to combine multiple tables.
- Used aggregate functions for business analysis.
- Wrote analytical queries to derive meaningful insights from purchase data.

## Project File
`elearning_analytics_assignment.sql`

This file contains database creation scripts, sample data insertion, JOIN queries, and analytical SQL queries.

## Conclusion
This project demonstrates the use of MySQL for analyzing e-learning purchase data and extracting useful business insights about learner behaviour, course demand, and revenue.
