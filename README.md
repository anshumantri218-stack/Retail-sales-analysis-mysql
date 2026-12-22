

Retail sales sql project.sql
Code
create a readme file for github
I've created a professional GitHub README for your Retail Sales Analysis Using SQL project based on your uploaded SQL file.

README created
Download your README
README.md

GitHub project documentation · Markdown

What's included?
Project overview

Project objectives

Tools and technologies

Dataset description

Data cleaning process

All 10 SQL business questions

Instructions to run the project

SQL skills demonstrated

Project conclusion

Upload to GitHub
Open your GitHub repository.

Click Add file → Upload files.

Upload README.md and your SQL project file.

Click Commit changes.

Your GitHub repository will now have professional project documentation suitable for your Data Analyst portfolio.


Convert to PDF

Uploading files? Try using connectors
Use connected apps to access all your documents automatically.



Retail Sales Analysis Using SQL
Project Overview
This project explores retail transaction data using MySQL. It
demonstrates how SQL can be used to inspect and clean sales data,
summarize business performance, and answer practical questions about
customers, products, transactions, and sales trends.

The analysis is contained in
Retail sales sql project.sql.

Objectives
Inspect retail transaction records.
Identify and remove records containing missing values.
Standardize gender values (M / F to Male / Female).
Analyze sales by product category and customer gender.
Examine monthly sales trends and identify high-performing months.
Identify high-value customers and transactions.
Understand customer activity by product category and time of day.
Tools and Technologies
Database: MySQL
Language: SQL
SQL concepts: SELECT, WHERE, DELETE, UPDATE, GROUP BY,
aggregate functions, ORDER BY, LIMIT, CASE, Common Table
Expressions (CTEs), and window functions (RANK()).
Dataset
The SQL script expects a table named retail in a MySQL database. The
columns referenced in the analysis are:

Column Purpose

transactions_id Transaction identifier

sale_date Date of the sale

sale_time Time of the sale

customer_id Customer identifier

gender Customer gender

age Customer age

category Product category

price_per_unit Price per unit

quantiy Quantity sold (column spelling used
in the supplied SQL script)

cogs Cost of goods sold

total_sale Total sale amount
Note: The dataset itself is not included in this repository by the
SQL script. Add the source dataset separately if you want others to
reproduce the analysis. Confirm the actual column names and data types
when importing it.

Project Workflow
1. Inspect the data
The script selects records from the retail table to review the
available data.

2. Data cleaning
Checks for NULL values across the columns used in the analysis.
Deletes rows containing a NULL in any of those columns.
Replaces M with Male and F with Female.
Selects the table again to review the cleaned records.
3. SQL business analysis
The script addresses the following ten business questions:

Retrieve all columns for sales made on November 5.
Retrieve clothing transactions with a quantity greater than two
during November 2022.
Calculate total sales revenue and transaction count for each product
category.
Calculate the average age of customers who purchased from the Beauty
category.
Retrieve transactions with total sales greater than 1,000, ordered
by sales amount.
Count transactions by gender within each product category.
Calculate monthly sales for each year and rank the months by sales
within each year.
Find the top five customers by total sales.
Count the unique customers who purchased from each category.
Group orders into morning, afternoon, and evening shifts and count
orders in each shift.
How to Run the Project
Install and open MySQL (for example, MySQL Workbench).
Create or select a database and import your retail dataset into a
table named retail.
Check that the imported column names and data types match the SQL
script.
Open Retail sales sql project.sql in MySQL Workbench.
Review the database name in the first statement (USE test02;) and
change it if your database has a different name.
Execute the statements in order. Review the data after the cleaning
statements before proceeding to the analysis queries.
Important Notes
The script uses DELETE to remove rows containing NULL values.
Run it on a copy of your data or back up the table first.
The supplied SQL file uses the column spelling quantiy. If your
table uses quantity, update the queries to match.
Check the imported transaction ID column name. The supplied file
displays a possible encoding/BOM artifact in that column reference;
replace it with the exact column name shown in your database if
necessary.
Check date formats and category spelling in your actual dataset.
Some date and category filters in the supplied queries may need to
be adjusted to match the stored values.
SET SQL_SAFE_UPDATES = 0 disables MySQL safe-update protection for
the session. Use it carefully.
Skills Demonstrated
Data inspection and data-quality checks
Handling missing values
Updating and standardizing categorical data
Aggregation and grouping
Filtering and sorting records
Customer and category-level analysis
Date-based sales analysis
CTEs and window functions
Translating business questions into SQL queries
Repository Structure
.
├── Retail sales sql project.sql
└── README.md
Conclusion
This project demonstrates a practical SQL workflow for retail sales
analysis, from basic data cleaning to answering business questions with
aggregations, date functions, CTEs, and window functions. It can serve
as a portfolio project to showcase foundational MySQL and data-analysis
skills.


