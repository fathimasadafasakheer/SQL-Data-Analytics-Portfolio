create database companydb;
use companydb;
create table employees(
employeeID int primary key,
name varchar(50),
Department varchar(50),
Salary decimal(10,2)
);
show tables;
create table emp(
employeeID int primary key,
name varchar(50),
Department varchar(50),
age int,
Salary Decimal(10,2),
JoiningDate DATE
);
insert into emp(employeeID,name,Department,age,Salary,JoiningDate)
values
(102,'sana','HR',33,46000,'2025-08-10'),
(103,'sahal','IT',23,43000,'2025-02-10');
insert into emp(employeeID,name,Department,age,Salary,JoiningDate)
values
(101,'sana','HR',33,45000,'2025-06-10');
select * from employees;
select*from emp;



--Functions
DELIMITER //
CREATE FUNCTION AnnualSalary(emp INT)
RETURNS INT
DETERMINISTIC
BEGIN
	RETURN emp * 12;
END //
DELIMITER ;
SELECT AnnualSalary(45000);
SELECT 
	Name,
    Salary,
    AnnualSalary(Salary) AS AnnualSalary
FROM emp;
DELIMITER //
CREATE FUNCTION SALARYCATEGORYS(Salary DECIMAL(10,2))
RETURNS VARCHAR(50)
DETERMINISTIC
BEGIN
	IF Salary>=50000 THEN
		RETURN 'HIGH SALARY';
	ELSE
	RETURN 'NORMAL SALARY';
    END IF;
END //
DELIMITER ;
SELECT
    employeeID,
    name,
    Salary,
    SALARYCATEGORYS(Salary) AS Category
FROM emp;

DELIMITER //
CREATE PROCEDURE GetEmployees1()
BEGIN
	SELECT*
    FROM emp;
END //
DELIMITER ;
CALL GetEmployees1();
DELIMITER //
CREATE PROCEDURE GetEmployeesByDepartment(
	IN dept VARCHAR(50)
    )
BEGIN
	SELECT*
    FROM emp
    WHERE Department = dept;
END //
DELIMITER ;
CALL GetEmployeesByDepartment('IT');

DELIMITER //
CREATE PROCEDURE EmployeeCount(
	OUT total int
    )
    BEGIN
		SELECT COUNT(*)
        INTO total
        FROM emp;
END //
DELIMITER ;
CALL EmployeeCount(@total);
SELECT @total;
DELIMITER //
CREATE PROCEDURE HighestSalary(
	OUT MaxSalary int
    )
    BEGIN
		SELECT MAX(Salary)
        INTO MaxSalary
        FROM emp;
END //
DELIMITER ;
CALL HighestSalary(@MaxSalary);
SELECT @MaxSalary;

DELIMITER //
CREATE PROCEDURE EmplyoeeSummary()
BEGIN
	SELECT COUNT(*) AS TotalEmployees
    FROM emp;
    SELECT AVG(Salary) AS AverageSalary
    FROM emp;
    SELECT MAX(Salary) AS HighestSalary
    FROM emp;    
END //
DELIMITER ;--to pass multiple values togther

DELIMITER //
CREATE PROCEDURE DeleteEmployee(
	IN emp_id int
    )
    BEGIN
		DELETE FROM emp
        WHERE EmployeeID = emp_id;
END //
DELIMITER ;
CALL DeleteEmployee(102);
DELIMITER //
CREATE PROCEDURE AddEmployee3(
		IN emp_id INT,
        IN emp_name VARCHAR(50),
        IN dept VARCHAR(50),
        IN age INT,
        IN Salary INT,
        IN JOINDate date
	)
    BEGIN
		INSERT INTO emp
        (employeeID,name,Department,age,Salary,joiningDate)
        VALUES
        (emp_id,emp_name,dept,age,Salary,JOINDate);
END //
DELIMITER ;
CALL AddEmployee3(104,'hanna','accounting',33,55000,'2025-01-09');
-- NORMALIZATION
CREATE TABLE StudentCourse (
    StudentID INT,
    StudentName VARCHAR(50),
    Courses VARCHAR(100),
    TeacherName VARCHAR(50),
    TeacherPhone VARCHAR(15)
);
INSERT INTO StudentCourse VALUES
(101, 'Hanna', 'Python, SQL', 'Aisha', '9876543210'),
(102, 'Rahul', 'Python', 'Aisha', '9876543210'),
(103, 'Sara', 'SQL, Power BI', 'John', '8765432100');
SELECT * FROM StudentCourse; 

CREATE TABLE StudentCourse__1NF(
    StudentID INT,
    StudentName VARCHAR(50),
    Course VARCHAR(50)
);
INSERT INTO StudentCourse__1NF VALUES
(101, 'Hanna', 'Python'),
(101, 'Hanna', 'SQL'),
(102, 'Rahul', 'Python'),
(103, 'Sara', 'SQL'),
(103, 'Sara', 'Power BI');
SELECT * FROM StudentCourse__1NF;

CREATE TABLE StudentCourse2(
    StudentID INT,
    CourseID VARCHAR(10),
    StudentName VARCHAR(50),
    CourseName VARCHAR(50),
    Marks INT
);
INSERT INTO StudentCourse2
(StudentID, CourseID, StudentName, CourseName, Marks)
VALUES
(101, 'C01', 'Hanna', 'Python', 85),
(101, 'C02', 'Hanna', 'SQL', 90),
(102, 'C01', 'Rahul', 'Python', 75),
(103, 'C02', 'Sara', 'SQL', 88);
SELECT * FROM StudentCourse2;
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50)
);	
INSERT INTO Students VALUES
(101, 'Hanna'),
(102, 'Rahul'),
(103, 'Sara');
SELECT * FROM Students;
CREATE TABLE Courses (
    CourseID VARCHAR(10) PRIMARY KEY,
    CourseName VARCHAR(50)
);
INSERT INTO Courses VALUES
('C01', 'Python'),
('C02', 'SQL'),
('C03', 'Power BI');
SELECT * FROM Courses;
CREATE TABLE Enrollment (
    StudentID INT,
    CourseID VARCHAR(10),
    Marks INT,
    PRIMARY KEY (StudentID, CourseID),

    FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID),

    FOREIGN KEY (CourseID)
        REFERENCES Courses(CourseID)
);
INSERT INTO Enrollment VALUES
(101, 'C01', 85),
(101, 'C02', 90),
(102, 'C01', 75),
(103, 'C02', 88);
SELECT * FROM Enrollment;
-- 3NF
CREATE TABLE Students1(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    DepartmentID VARCHAR(10)
);
INSERT INTO Students1 VALUES
(101, 'Hanna', 'D01'),
(102, 'Rahul', 'D01'),
(103, 'Sara', 'D02');
SELECT * FROM Students1;
CREATE TABLE Departments (
    DepartmentID VARCHAR(10) PRIMARY KEY,
    DepartmentName VARCHAR(50)
);
INSERT INTO Departments VALUES
('D01', 'Computer Science'),
('D02', 'Commerce');
SELECT * FROM Departments;
