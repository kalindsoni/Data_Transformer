CREATE DATABASE company_db;
USE company_db;


CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    RegistrationDate DATE NOT NULL
);

CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Employees (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

INSERT INTO Customers (CustomerID, FirstName, LastName, Email, RegistrationDate) VALUES
("John", "Doe", "john.doe@email.com", "2022-03-15"),
("Jane", "Smith", "jane.smith@email.com", "2021-11-02");

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(1, "2023-07-01", 150.50),
(2, "2023-07-03", 200.75);

INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, HireDate, Salary) VALUES
("Alice", "Johnson", "Sales", "2020-05-10", 55000.00),
("Bob", "Williams", "IT", "2019-08-21", 65000.00),
("Carol", "Davis", "HR", "2021-01-15", 48000.00);

SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Employees;

SELECT o.OrderID, c.FirstName, c.LastName, o.OrderDate, o.TotalAmount
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;

SELECT o.OrderID, c.FirstName, c.LastName, o.OrderDate, o.TotalAmount
FROM Orders o
LEFT JOIN Customers c ON o.CustomerID = c.CustomerID;

SELECT o.OrderID, c.FirstName, c.LastName, o.OrderDate, o.TotalAmount
FROM Orders o
RIGHT JOIN Customers c ON o.CustomerID = c.CustomerID;

SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT Department, COUNT(*) AS EmployeeCount, AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY Department;

SELECT c.CustomerID, c.FirstName, c.LastName FROM Customers c WHERE c.CustomerID IN (SELECT o.CustomerID FROM Orders o WHERE o.TotalAmount > (SELECT AVG(TotalAmount) FROM Orders));

SELECT * FROM Employees WHERE Salary > (SELECT AVG(Salary) FROM Employees);

SELECT OrderID, OrderDate, YEAR(OrderDate) AS orderyear , MONTH(OrderDate) AS ordermonth from Orders;

SELECT OrderID, OrderDate, CURDATE() AS currentdate, DATEDIFF(CURDATE(), OrderDate) AS datedifference FROM Orders;

SELECT OrderID,OrderDate, DATE_FORMAT(OrderDate, '%d-%b-%Y') AS formatedorderdate FROM Orders;

SELECT CustomerID, CONCAT(FirstName, ' ', LastName) AS full_name from Customers;

SELECT CustomerID, FirstName, REPLACE (FirstName, 'John', 'jonathan') AS newfirstname FROM Customers;

SELECT CustomerID, UPPER(FirstName) AS firstnameupper , LOWER(LastName) AS lastnamelower FROM Customers;

SELECT TRIM(Email) AS TrimmedEmail FROM Customers;

SELECT OrderID, CustomerID, TotalAmount, SUM(TotalAmount) OVER(ORDER BY OrderDate, OrderID) AS runningtotal FROM Orders;

SELECT OrderID, TotalAmount, RANK() OVER (ORDER BY TotalAmount) AS amountrank FROM Orders;

SELECT OrderID, TotalAmount,
	CASE
		WHEN TotalAmount > 1000 THEN 10
		WHEN TotalAmount > 500 THEN 05
        ELSE 0
	END AS discountper,
    CASE
		WHEN TotalAmount > 1000 THEN TotalAmount * 0.90
		WHEN TotalAmount > 500 THEN TotalAmount * 0.95
        ELSE TotalAmount
	END AS finalamount
FROM Orders;

SELECT EmployeeID, FirstName, LastName, Salary, 
	CASE
		WHEN Salary > 60000 THEN 'high'
		WHEN Salary > 40000 THEN 'medium'
        ELSE 'low'
	END AS salarycatogory
FROM Employees;
