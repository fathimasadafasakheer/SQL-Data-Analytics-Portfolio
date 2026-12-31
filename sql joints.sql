CREATE DATABASE Employeesdb;
USE Employeesdb;
create table Employees(
employeeID int primary key,
NAME varchar(50),
DepartmentID varchar(50),
Salary decimal(10,2)
);
show tables;
insert into Employees(employeeID,NAME,DepartmentID,Salary)
values
(101,'Hanna',1,45000),
(102,'Aisha',2,40000),
(103,'Rahul',3,35000),
(104,'John',1,55000),
(105,'Sara',3,48000);
select * from Employees;

create table Departments(
DepartmentID varchar(50),
DepartmentName varchar(50)
);
show tables;
insert into Departments(DepartmentID ,DepartmentName)
values
(1,'IT'),
(2,'HR'),
(3,'Sales'),
(4,'Finance');
select * from Departments;
select Employees.NAME,Departments.DepartmentName
from Employees inner join Departments
on Employees.DepartmentID = Departments.DepartmentID;
select Employees.NAME,Departments.DepartmentName
from Employees right join Departments
on Employees.DepartmentID = Departments.DepartmentID;
select Employees.Name, Departments.DepartmentName
from Employees cross join Departments;
select Employees.NAME,Departments.DepartmentName
from Employees left join Departments
on Employees.DepartmentID = Departments.DepartmentID;

CREATE TABLE Employe1(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    JobTitle VARCHAR(50),
    ManagerID INT
);
show tables;
INSERT INTO Employe1
(EmployeeID, EmployeeName, JobTitle, ManagerID)
VALUES
(101, 'Hanna', 'CEO', NULL),
(102, 'Aisha', 'HR Manager', 101),
(103, 'Rahul', 'Sales Manager', 101),
(104, 'John', 'HR Executive', 102),
(105, 'Sara', 'Sales Executive', 103),
(106, 'Ali', 'Sales Executive', 103);
select * from Employe1;
SELECT
	E.EmployeeName AS Employee,
    E.EmployeeName AS Managerr
FROM workers E   
LEFT JOIN workers M
ON E.ManagerID = M.EmployeeID; 

create table CUSTOMERS(
 CustomerID INT PRIMARY KEY,
 CustomerName VARCHAR(50),
 ReferredBy int);
 show tables;
 INSERT INTO CUSTOMERS
(CustomerID, CustomerName, ReferredBy)
VALUES
(1, 'Anu', NULL),
(2, 'Sara',1),
(3, 'John', 1),
(104, 'Ali',2);
 select * from  CUSTOMERS;
	select
    C.CustomerName AS customer,
	R.CustomerName.ReferedName
from CUSTOMERS C 
left join CUSTOMERS R
on C.ReferedName=R.CustomerID;
select * from employees;


