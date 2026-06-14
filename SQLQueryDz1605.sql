CREATE DATABASE Dz1605
USE Dz1605

CREATE TABLE Employees(
EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
FirstName NVARCHAR(50) NOT NULL,
LastName NVARCHAR(50),
Salary MONEY,
DepartmentID INT NOT NULL,
Bonus MONEY NULL
)

INSERT INTO Employees(FirstName,LastName,Salary,DepartmentID)
VALUES
('John','Smith',50000,1),
('Emma','Johnson',62000,2),
('Michael','Brown',45000,1),
('Sophia','Davis',70000,3),
('William','Wilson',30000,1),
('Olivia','Taylor',80000,2),
('James','Anderson',55000,3),
('Charlotte','Thomas',NULL,1)

DECLARE @deptID INT = 1
UPDATE Employees
SET Salary=Salary*1.1
WHERE DepartmentID=@deptID
SELECT * FROM Employees

DECLARE @i INT = 1
DECLARE @maxID INT
DECLARE @name NVARCHAR(50)
SELECT @maxID=MAX(EmployeeID) FROM Employees
WHILE @i <= @maxID
BEGIN
SELECT @name = FirstName FROM Employees WHERE EmployeeID = @i
PRINT @name
SET @i = @i + 1
END

SELECT FirstName,
CASE
WHEN Salary >= 70000 THEN 'High'
WHEN Salary >= 50000 THEN 'Medium'
ELSE 'Low'
END AS Status
FROM Employees

DECLARE @MinSalary MONEY = 50000
SELECT * FROM Employees WHERE Salary > @MinSalary

DECLARE @avg MONEY
SELECT @avg = AVG(Salary) FROM Employees
UPDATE Employees
SET Salary = @avg
WHERE Salary IS NULL

UPDATE Employees
SET Bonus = 
CASE
WHEN Salary > 60000 THEN Salary * 0.05
ELSE Salary * 0.03
END
UPDATE Employees
SET Salary = Salary + Bonus

DECLARE @d INT = 1
DECLARE @maxD INT
DECLARE @sum MONEY
SELECT @maxD = MAX(DepartmentID) FROM Employees
WHILE @d <= @maxD
BEGIN
SELECT @sum = SUM(Salary)
FROM Employees
WHERE DepartmentID = @d
PRINT 'Department ' + CAST(@d AS NVARCHAR(10)) +
': Total salary - ' + CAST(@sum AS NVARCHAR(30))
SET @d = @d + 1
END

SELECT *
FROM Employees e
WHERE Salary > (
SELECT AVG(Salary)
FROM Employees
WHERE DepartmentID = e.DepartmentID
)
AND (
SELECT AVG(Salary)
FROM Employees
WHERE DepartmentID = e.DepartmentID
) > 55000

SELECT DepartmentID,
SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DepartmentID