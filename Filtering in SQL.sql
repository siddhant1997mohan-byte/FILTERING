##Create the following dummy table in MySQL Workbench using CREATE FUNCTION-
##Sample Table:EmpID (101 102 103 104 105 106 107 108 109 110) EmpName (Rahul Mehta, Priya Sharma, Aman Singh, Neha Patel, Karan Joshi, Divya Nair, Raj Kumar, Simran Kaur, 
## Arjun Reddy, Anjali Das) Department (Sales, HR, IT, Sales, Marketing, IT, HR, Finance, IT, Sales) City (Delhi, Mumbai, Bengaluru, Delhi, Pune, Chennai, Delhi, Mumbai,
## Hyderabad, Kolkata) Salary (55000, 62000, 72000, 48000, 45000, 81000, 60000, 58000, 70000, 51000) HireDate(2020 04 12,2019 09 25,2021 03 10,2022 01 14,2018 07 22,
## 2019 12 11,2020 05 28,2021 08 03,2022 02 18,2023 01 15)

create database company;
use company;

create table employees (
EmpId int primary key,
EmpName varchar (50),
Department varchar (30),
City varchar (30),
Salary int,
HireDate DATE
);
Select * from employees;

INSERT INTO Employees (EmpID, EmpName, Department, City, Salary, HireDate)
VALUES
(101, 'Rahul Mehta',  'Sales',     'Delhi',      55000, '2020-04-12'),
(102, 'Priya Sharma', 'HR',        'Mumbai',     62000, '2019-09-25'),
(103, 'Aman Singh',   'IT',        'Bengaluru',  72000, '2021-03-10'),
(104, 'Neha Patel',   'Sales',     'Delhi',      48000, '2022-01-14'),
(105, 'Karan Joshi',  'Marketing', 'Pune',       45000, '2018-07-22'),
(106, 'Divya Nair',   'IT',        'Chennai',    81000, '2019-12-11'),
(107, 'Raj Kumar',    'HR',        'Delhi',      60000, '2020-05-28'),
(108, 'Simran Kaur',  'Finance',   'Mumbai',     58000, '2021-08-03'),
(109, 'Arjun Reddy',  'IT',        'Hyderabad',  70000, '2022-02-18'),
(110, 'Anjali Das',   'Sales',     'Kolkata',    51000, '2023-01-15');

select * from employees;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
## Q.1 Show employees working in either the ‘IT’ or ‘HR’ departments.
## ANS:

select * from employees
where Department in ( 'IT' , 'HR');

## DONE Question 1
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
## Q.2  Retrieve employees whose department is in ‘Sales’, ‘IT’, or ‘Finance’.
## ANS:

select * from employees
WHERE Department IN ('Sales', 'IT', 'Finance');

## DONE question 2
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## Q.3  Display employees whose salary is between ₹50,000 and ₹70,000
## ANS:

SELECT * FROM employees
WHERE Salary BETWEEN 50000 AND 70000;

## DONE question 3
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## Q.4  List employees whose names start with the letter ‘A’.
## ANS: 


SELECT * FROM employees
WHERE EmpName LIKE 'A%';

# DONE question 4
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## Q.5  Find employees whose names contain the substring ‘an’.
## ANS:

SELECT * FROM employees
WHERE EmpName LIKE '%an%';

## DONE question 5
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## Q.6 Show employees who are from ‘Delhi’ or ‘Mumbai’ and earn more than ₹55,000.
## ANS:

SELECT * FROM employees
WHERE City IN ('Delhi', 'Mumbai')
AND Salary > 55000;

## DONE question 6
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
## Q.7 Display all employees except those from the ‘HR’ department.
## ANS:

SELECT * FROM employees
WHERE Department <> 'HR';

## DONE question 7
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## Q.8 Get all employees hired between 2019 and 2022, ordered by HireDate (oldest first).
## ANS:

SELECT * FROM employees
WHERE HireDate BETWEEN '2019-01-01' AND '2022-12-31'
ORDER BY HireDate ASC;

## DONE question 8