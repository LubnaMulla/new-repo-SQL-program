CREATE DATABASE CTE;
USE CTE;
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Department VARCHAR(50),
    Salary DECIMAL(10, 2),
    ManagerID INT,
    FOREIGN KEY (ManagerID) REFERENCES Employee(EmployeeID)
);

INSERT INTO Employee (EmployeeID, FirstName, LastName, Department, Salary, ManagerID) VALUES
(1, 'John', 'Smith', 'IT', 75000.00, NULL),
(2, 'Jane', 'Doe', 'HR', 60000.00, 1),
(3, 'Alice', 'Brown', 'Finance', 55000.00, 1),
(4, 'Bob', 'Green', 'IT', 72000.00, 2),
(5, 'Charlie', 'Ray', 'HR', 50000.00, 2);

SELECT *from Employee;

-- Query to calculate average salary of department
WITH AvgSalaryByDept AS (
    SELECT Department, AVG(Salary) AS AvgSalary
    FROM Employee
    GROUP BY Department
)
SELECT *
FROM AvgSalaryByDept;

CREATE TABLE cteReports (
    FullName VARCHAR(255),
    EmpLevel INT,
    Manager VARCHAR(255)
);

INSERT INTO cteReports (FullName, EmpLevel, Manager) VALUES
('John Smith', 1, NULL),
('Jane Doe', 2, 'John Smith'),
('Alice Brown', 2, 'John Smith'),
('Bob Green', 3, 'Jane Doe'),
('Charlie Ray', 3, 'Jane Doe');

WITH
  cteReports (EmpID, FirstName, LastName, MgrID, EmpLevel)
  AS
  (
    SELECT EmployeeID, FirstName, LastName, ManagerID, 1
    FROM Employees
    WHERE ManagerID IS NULL
    UNION ALL
    SELECT e.EmployeeID, e.FirstName, e.LastName, e.ManagerID, 
      r.EmpLevel + 1
    FROM Employees e
      INNER JOIN cteReports r
        ON e.ManagerID = r.EmpID
  )

SELECT
  FirstName + ' ' + LastName AS FullName, 
  EmpLevel,
  (SELECT FirstName + ' ' + LastName FROM Employees 
    WHERE EmployeeID = cteReports.MgrID) AS Manager
FROM cteReports 
ORDER BY EmpLevel, MgrID



