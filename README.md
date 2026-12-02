🏢 Company Database Management System

📌 About the Project
The Company Database Management System is a beginner-friendly SQL
project designed to demonstrate how a company can organize and analyze
its business information using a relational database.

The database contains three main tables:
  Table                               Description
  Customers                       Stores customer names, email
addresses, and registration dates

  Orders                          Stores customer orders, order
dates, and total amounts
Employees                       Stores employee names, departments,
joining dates, and salaries
The Orders table is connected to the Customers table through a
foreign-key relationship. This makes it possible to connect each order
with the customer who placed it.
✨ Project Highlights
- Created a company database with three related tables.
- Used primary keys and foreign keys to define relationships.
- Applied constraints such as NOT NULL and UNIQUE to maintain data
  quality.
- Added sample customer, order, and employee records.
- Retrieved and combined information from multiple tables.
- Compared employee salaries and order amounts.
- Analyzed employee departments using aggregate calculations.
- Worked with date and text functions.
- Calculated running totals and rankings.
- Used conditional logic to categorize salaries and calculate
  discounts.
🛠️ Technologies Used
  Technology            Purpose
  MySQL             Database management
SQL               Creating, storing, retrieving, and analyzing data
MySQL Workbench   Writing and executing SQL queries
🗂️ Database Structure
1. Customers
Contains basic customer information, including a unique customer ID,
first name, last name, email address, and registration date.
2. Orders
Contains order information, including a unique order ID, the customer
ID, order date, and total order amount. The customer ID connects this
table to the Customers table.
3. Employees
Contains employee information, including employee ID, first name, last
name, department, hire date, and salary.
🔗 Relationship Between Tables
The Customers and Orders tables have a one-to-many relationship:
- One customer can place multiple orders.
- Each order belongs to one customer.
- The customer ID in the Orders table references the customer ID in
  the Customers table.
The Employees table is independent in this project.
📚 SQL Concepts Covered
  SQL Concept                         What I Practised
  Database creation                   Creating and selecting a database

  Table creation                      Defining tables and their columns

  Constraints                         Primary key, foreign key, NOT NULL,
UNIQUE

  INSERT                              Adding records to tables

  SELECT                              Retrieving records

  INNER JOIN                          Displaying only matching customer
and order records

  LEFT JOIN                           Keeping all records from the left
table

  RIGHT JOIN                          Keeping all records from the right
table

  UNION                               Combining results to demonstrate a
full outer join

  GROUP BY                            Grouping employees by department

  Aggregate functions                 Calculating employee counts and
average salaries

  Subqueries                          Using one query inside another
query

  Date functions                      Extracting year and month,
formatting dates, and finding date
differences

  String functions                    Combining, replacing, trimming, and
changing the case of text

  Window functions                    Calculating running totals and
ranking orders
CASE expression                     Categorizing salaries and
calculating conditional discounts
📊 What This Project Can Demonstrate
Customer and Order Analysis
The JOIN queries combine customer details with order information. They
demonstrate how related records can be retrieved from multiple tables.
Employee Department Analysis
The department summary groups employees by department and calculates the
number of employees and average salary in each department.
Subquery Analysis
The subqueries identify customers whose order amounts are above the
average order amount and employees whose salaries are above the average
employee salary.
Date Analysis
The date functions demonstrate how to extract the year and month from an
order date, compare dates, calculate the difference between dates, and
display dates in a readable format.
Text Analysis
The string functions demonstrate how to combine first and last names,
replace a name, convert text to uppercase or lowercase, and remove extra
spaces.
Window Function Analysis
The window functions calculate a running order total and rank orders
according to their amounts.
Conditional Analysis
The CASE expressions assign discount percentages based on order amounts
and classify employee salaries into high, medium, and low categories.
🎥 Video Explanation
(https://drive.google.com/file/d/1IkDdM7lG14jqUJv5LANrsULcva0GqdYu/view?usp=drivesdk)
Project walkthrough: Add your YouTube video link
here
Suggested 3-Minute Video Script
0:00--0:25 | Introduction

Hello everyone. In this project, I have created a Company Database
Management System using MySQL. It manages three main types of
information: customers, orders, and employees.

0:25--0:55 | Database Structure

First, I created the company database and three tables: Customers,
Orders, and Employees. Each table has its own primary key. The Orders
table is connected to the Customers table using a foreign key.

0:55--1:25 | Data and Joins

Next, I inserted sample records into all three tables. I used INNER
JOIN, LEFT JOIN, and RIGHT JOIN to combine customer and order
information. I also used UNION to demonstrate a full outer join result.

1:25--1:55 | Grouping and Subqueries

After that, I used GROUP BY, COUNT, and AVG to calculate department-wise
employee statistics. I also used subqueries to find customers with
above-average order amounts and employees earning above the average
salary.

1:55--2:25 | Date and String Functions

I demonstrated date functions such as YEAR, MONTH, CURDATE, DATEDIFF,
and DATE_FORMAT. I also used string functions such as CONCAT, REPLACE,
UPPER, LOWER, and TRIM.

2:25--2:50 | Window Functions and CASE

Finally, I used window functions to calculate running totals and rank
orders. I used CASE expressions to categorize employee salaries and
calculate order discounts.

2:50--3:00 | Conclusion

This project helped me practise important SQL concepts and understand
how relational databases work in a real-world company scenario. Thank
you for watching.
⚠️ Important Notes
- The sample order records refer to customer IDs 1 and 2. These IDs
  must match the actual customer records in your database.
- The sample order amounts are below the discount thresholds used in
  the project, so the sample records receive a zero discount.
- AUTO_INCREMENT values can change if records have previously been
  inserted or deleted.
- MySQL does not support a direct FULL OUTER JOIN keyword. The project
  demonstrates the result by combining LEFT JOIN and RIGHT JOIN using
  UNION.
- Window functions require a modern MySQL version. MySQL 8.0 or later
  is recommended.
🎯 Learning Outcomes
By completing this project, I practised:
- Designing a relational database.
- Understanding primary-key and foreign-key relationships.
- Retrieving and combining information from multiple tables.
- Analyzing data with aggregate functions and subqueries.
- Working with date and string functions.
- Applying window functions and conditional logic.
👨‍💻 Author
Your Name
MySQL Database Project
⭐ If you find this project useful, consider giving the repository a
star!
</p>
