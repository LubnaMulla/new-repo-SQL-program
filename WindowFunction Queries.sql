
-- CREATE  Database WindowFunc
-- Create the table named 'Employees'
USE WindowFunc;
CREATE TABLE Employees (
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(50),
    Salary INT
);
-- Insert the provided data into the 'Employees' table
INSERT INTO Employees (Name, Age, Department, Salary) VALUES
    ('Ramesh', 20, 'Finance', 50000),
    ('Suresh', 22, 'Finance', 50000),
    ('Ram', 28, 'Finance', 20000),
    ('Deep', 25, 'Sales', 30000),
    ('Pradeep', 22, 'Sales', 20000);
    
   -- SELECT * from Employees;
   -- Query 1 to find Average  SELECT Name, Age, Department, Salary, 
     --  AVG(Salary) OVER( PARTITION BY Department) AS Avg_Salary
-- FROM Employees
 
 -- Query 2 to find rank SELECT Name, Department, Salary,
      -- RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS emp_rank
-- FROM Employees;
 
-- Query 3 to find Dense rank SELECT Name, Department, Salary,
     --  DENSE_RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS emp_dense_rank
-- FROM Employees;

-- Query 4 to find Row Number SELECT Name, Department, Salary,
       -- ROW_NUMBER() OVER(PARTITION BY Department ORDER BY Salary DESC) AS emp_row_no
-- FROM Employees;

-- Query 5 to find percent rank SELECT Name, Department, Salary,
       -- PERCENT_RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS emp_percent_rank
-- FROM Employees;

