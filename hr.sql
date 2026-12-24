CREATE DATABASE HR_Analytics;

USE HR_Analytics;
SELECT * FROM employees;
use HR_Analytics;
show tables;
select * from employees;

USE HR_Analytics;

CREATE TABLE employees (
    EmployeeID INT PRIMARY KEY,
    Age INT,
    Gender VARCHAR(20),
    Department VARCHAR(50),
    JobRole VARCHAR(50),
    MonthlyIncome INT,
    Attrition VARCHAR(10)
);

#Query 2: Total Employees
show tables;
SELECT COUNT(*) AS Total_Employees
FROM employees;

#Query 3: Department-wise Employees
SELECT Department, COUNT(*) AS Total_Employees
FROM employees
GROUP BY Department;

#Query 4: Gender-wise Employees
SELECT Gender, COUNT(*) AS Total_Employees
FROM employees
GROUP BY Gender;

#Query 5: Average Monthly Salary
SELECT AVG(MonthlyIncome) AS Average_Salary
FROM employees;

#Query 6: Attrition Count
SELECT Attrition, COUNT(*) AS Employee_Count
FROM employees
GROUP BY Attrition;

#Query 7: Highest Salary
SELECT MAX(MonthlyIncome) AS Highest_Salary
FROM employees;

#Query 8: Department-wise Average Salary
SELECT Department, AVG(MonthlyIncome) AS Average_Salary
FROM employees
GROUP BY Department;

#Query 9: Employees with More Than 5 Years Experience
SELECT *
FROM employees
WHERE MonthlyIncome > 5000;

describe employees;

#Query 10: Employees Who Left the Company
SELECT *
FROM employees
WHERE Attrition = 'Yes';