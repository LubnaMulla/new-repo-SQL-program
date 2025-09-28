
CREATE DATABASE SQLPractice;
USE SQLPractice;
CREATE TABLE Worker (
    WORKER_ID INT NOT NULL PRIMARY KEY,
    FIRST_NAME CHAR(25),
    LAST_NAME CHAR(25),
    SALARY INT,
    JOINING_DATE DATETIME,
    DEPARTMENT CHAR(25)
);

INSERT INTO Worker (WORKER_ID, FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPARTMENT) VALUES
    (1, 'Monika', 'Arora', 100000, '2021-02-20 09:00:00', 'HR'),
    (2, 'Niharika', 'Verma', 80000, '2021-06-11 09:00:00', 'Admin'),
    (3, 'Vishal', 'Singhal', 300000, '2021-02-20 09:00:00', 'HR'),
    (4, 'Amitabh', 'Singh', 500000, '2021-02-20 09:00:00', 'Admin'),
    (5, 'Vivek', 'Bhati', 500000, '2021-06-11 09:00:00', 'Admin'),
    (6, 'Vipul', 'Diwan', 200000, '2021-06-11 09:00:00', 'Account'),
    (7, 'Satish', 'Kumar', 75000, '2021-01-20 09:00:00', 'Account'),
    (8, 'Geetika', 'Chauhan', 90000, '2021-04-11 09:00:00', 'Admin');

CREATE TABLE Bonus (
    WORKER_REF_ID INT,
    BONUS_AMOUNT INT,
    BONUS_DATE DATETIME,
    FOREIGN KEY (WORKER_REF_ID) REFERENCES Worker(WORKER_ID) ON DELETE CASCADE
);

INSERT INTO Bonus (WORKER_REF_ID, BONUS_AMOUNT, BONUS_DATE) VALUES
    (1, 5000, '2023-02-20'),
    (2, 3000, '2023-06-11'),
    (3, 4000, '2023-02-20'),
    (1, 4500, '2023-02-20'),
    (2, 3500, '2023-06-11');

CREATE TABLE Title (
    WORKER_REF_ID INT,
    WORKER_TITLE CHAR(25),
    AFFECTED_FROM DATETIME,
    FOREIGN KEY (WORKER_REF_ID) REFERENCES Worker(WORKER_ID) ON DELETE CASCADE
);

INSERT INTO Title (WORKER_REF_ID, WORKER_TITLE, AFFECTED_FROM) VALUES
    (1, 'Manager', '2023-02-20 00:00:00'),
    (2, 'Executive', '2023-06-11 00:00:00'),
    (8, 'Executive', '2023-06-11 00:00:00'),
    (5, 'Manager', '2023-06-11 00:00:00'),
    (4, 'Asst. Manager', '2023-06-11 00:00:00'),
    (7, 'Executive', '2023-06-11 00:00:00'),
    (6, 'Lead', '2023-06-11 00:00:00'),
    (3, 'Lead', '2023-06-11 00:00:00');
    
    SELECT * from Bonus;
    SELECT * from Worker;
    SELECT * from Title;
    
    -- SQL Query to Display FIRST_NAME with Alias WORKER_NAME.
    Select FIRST_NAME AS WORKER_NAME from Worker;
    
    -- SQL Query to Display FIRST_NAME in Upper Case from the Worker Table.
    Select upper(FIRST_NAME) from Worker;
    
    -- SQL Query to Display Unique DEPARTMENT Values from the Worker Table.
    Select distinct DEPARTMENT from Worker; 
    
    -- SQL Query to Display the First 3 Chars of FIRST_NAME from the Worker Table.
    Select substring(FIRST_NAME,1,3) from Worker; 
    
    -- SQL Query to Find the Position of Alphabet ‘a’ in the FIRST_NAME Column.
    SELECT INSTR(FIRST_NAME, 'a') FROM Worker WHERE FIRST_NAME = 'Amitabh'; 
    
    -- SQL Query to Fetch FIRST_NAME from the Worker Table With No White Spaces on the Right.
    Select RTRIM(FIRST_NAME) from Worker;
    
    -- SQL Query to List DEPARTMENT from the Worker Table With No White Spaces on the Left.
    Select LTRIM(DEPARTMENT) from Worker;
    
    -- SQL Query to Display Unique DEPARTMENT Values and Their Lengths from the Worker Table.
    SELECT DISTINCT DEPARTMENT, LENGTH(DEPARTMENT) AS Department_Length FROM Worker;
    
    -- Write SQL Query to Replace ‘a’ with ‘A’ in FIRST_NAME from the Worker Table.
    Select REPLACE(FIRST_NAME,'a','A') from Worker; 
    
    -- Write SQL Query to Combine FIRST_NAME and LAST_NAME into COMPLETE_NAME.
--  SELECT FIRST_NAME || ' ' || LAST_NAME AS COMPLETE_NAME FROM Worker; is not standard in most SQL databases, and specifically, the || operator is not the correct syntax for string concatenation in MySQL.
-- In MySQL, you should use the CONCAT() function
    SELECT CONCAT(FIRST_NAME, ' ', LAST_NAME) AS COMPLETE_NAME
FROM Worker;  

-- SQL Query to Print Worker Details Ordered by FIRST_NAME Ascending and DEPARTMENT Descending.
Select * from Worker order by FIRST_NAME asc;

-- SQL Query to Print Worker Details Ordered by FIRST_NAME Ascending and DEPARTMENT Descending.
Select * from Worker order by FIRST_NAME asc, DEPARTMENT desc;

-- SQL Query to Print Worker Details with First Names “Vipul” and “Satish”.
Select * from Worker where FIRST_NAME in ('Vipul','Satish');

-- SQL Query to Print Worker Details Excluding First Names (“Vipul” and “Satish”).
Select * from Worker where FIRST_NAME not in ('Vipul','Satish');

-- SQL Query to Print Worker Details with DEPARTMENT Name as “Admin”.
Select * from Worker where DEPARTMENT like 'Admin%';

-- SQL Query to Print Worker Details Whose FIRST_NAME Contains ‘a’.
Select * from Worker where FIRST_NAME like '%a%';

-- SQL Query to List Worker Info Whose FIRST_NAME Ends with ‘a’.
Select * from Worker where FIRST_NAME like '%a';

-- SQL Query to Fetch Workers Whose FIRST_NAME Ends with ‘h’ and Has 6 Letters.
Select * from Worker where FIRST_NAME like '_____h' AND LENGTH(FIRST_NAME) = 6;

-- SQL Query to Show Worker Info Whose SALARY is Between 100000 & 500000.
Select * from Worker where SALARY between 100000 and 500000;

-- SQL Query to Display Workers Who Joined in Feb 2021. use the WHERE clause with a DATE comparison using strftime() to match that specific month and year.
-- The query you provided uses the strftime() function, which is not available in MySQL. This function is typically used in other SQL dialects like SQLite.
SELECT * FROM Worker WHERE strftime('%Y', JOINING_DATE) = '2021' AND strftime('%m', JOINING_DATE) = '02';

-- Option 1: Using DATE_FORMAT() (similar to SQLite's strftime)
-- This approach works but can be less performant on large tables.
SELECT *
FROM Worker
WHERE DATE_FORMAT(JOINING_DATE, '%Y') = '2021'
  AND DATE_FORMAT(JOINING_DATE, '%m') = '02';

-- Option 2: Using a date range (recommended for better performance)
-- This approach allows MySQL to use an index on the JOINING_DATE column.
SELECT *
FROM Worker
WHERE JOINING_DATE >= '2021-02-01'
  AND JOINING_DATE < '2021-03-01';

-- sql query to find the 3 highest salary
SELECT DISTINCT SALARY
FROM Worker
ORDER BY SALARY DESC
LIMIT 3;

-- write a query to find the 3 highest salary using windowing functions? To find the 3 highest salaries using a window function, you can use the DENSE_RANK() or RANK() function. Both functions assign a rank to each row within a partition of a result set.
-- Using DENSE_RANK()
SELECT SALARY
FROM (
    SELECT
        SALARY,
        DENSE_RANK() OVER (ORDER BY SALARY DESC) as Ranks
    FROM Worker
) as RankedSalaries
WHERE Ranks <= 3;

-- Using RANK()
SELECT SALARY
FROM (
    SELECT
        SALARY,
        RANK() OVER (ORDER BY SALARY DESC) as Ranks
    FROM Worker
) as RankedSalaries
WHERE Ranks <= 3;


-- To find the 3 highest salaries using a Common Table Expression (CTE), you can combine the CTE with a window function like DENSE_RANK(). This approach is often preferred for its readability and modularity, as it separates the logic for ranking from the final selection.
WITH RankedSalaries AS (
    SELECT
        WORKER_ID,
        FIRST_NAME,
        SALARY,
        DENSE_RANK() OVER (ORDER BY SALARY DESC) as SalaryRank
    FROM Worker
)
SELECT SALARY
FROM RankedSalaries
WHERE SalaryRank <= 3;

-- create a stored procedure to find the highest salary department wise and execute the procedure
DELIMITER //
CREATE PROCEDURE GetHighestSalaryPerDepartment()
BEGIN
    WITH RankedWorkers AS (
        SELECT
            WORKER_ID,
            FIRST_NAME,
            SALARY,
            DEPARTMENT,
            ROW_NUMBER() OVER (PARTITION BY DEPARTMENT ORDER BY SALARY DESC) as rn
        FROM Worker
    )
    SELECT
        WORKER_ID,
        FIRST_NAME,
        SALARY,
        DEPARTMENT
    FROM RankedWorkers
    WHERE rn = 1;
END //

DELIMITER ;
CALL GetHighestSalaryPerDepartment();
-- To count the number of employees per department, you can use the COUNT() aggregate function with a GROUP BY clause
SELECT
    DEPARTMENT,
    COUNT(WORKER_ID) AS NumberOfEmployees
FROM Worker
GROUP BY
    DEPARTMENT;
    
    
    -- create a new table " Test_Employees" and add the columns same like employee table in it and insert sample records in it
    CREATE TABLE Test_Employees AS
SELECT * FROM Worker WHERE 1=0;
-- The condition WHERE 1=0 is always false, so it copies the table structure without inserting any records

INSERT INTO Test_Employees (WORKER_ID, FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPARTMENT) VALUES
(101, 'Rahul', 'Sharma', 75000, '2023-01-15 09:00:00', 'IT'),
(102, 'Priya', 'Gupta', 95000, '2023-03-22 09:00:00', 'HR'),
(103, 'Sanjay', 'Kumar', 60000, '2023-05-10 09:00:00', 'Finance'),
(104, 'Anjali', 'Singh', 120000, '2023-02-01 09:00:00', 'IT'),
(105, 'Vikram', 'Yadav', 85000, '2023-04-18 09:00:00', 'HR'),
(106, 'Deepak', 'Mishra', 150000, '2023-06-30 09:00:00', 'Finance'),
(107, 'Shreya', 'Chauhan', 70000, '2023-01-25 09:00:00', 'Marketing'),
(108, 'Rohan', 'Patel', 90000, '2023-03-14 09:00:00', 'Marketing'),
(109, 'Kavita', 'Jain', 110000, '2023-05-20 09:00:00', 'Sales'),
(110, 'Arjun', 'Mehta', 130000, '2023-04-05 09:00:00', 'Sales');

Select * from Test_Employees;

-- write a query to use lead and lag functions in the table. The LEAD() and LAG() functions are used to access data from a subsequent row or a preceding row, respectively, within the same result set, without a self-join.

SELECT
    FIRST_NAME,
    SALARY,
    JOINING_DATE,
    LAG(SALARY, 1) OVER (ORDER BY JOINING_DATE) AS Previous_Employee_Salary,
    LEAD(SALARY, 1) OVER (ORDER BY JOINING_DATE) AS Next_Employee_Salary
FROM Worker
ORDER BY JOINING_DATE;

-- write a query to get even and odd employee ids in the employee table.using the modulo operator (%) which returns the remainder of a division.
-- Query for Odd Employee IDs. To find odd WORKER_IDs, you need to check for a remainder of 1 when dividing by 2
SELECT
    WORKER_ID,
    FIRST_NAME,
    SALARY
FROM
    Worker
WHERE
    MOD(WORKER_ID, 2) <> 0;
    
    -- Query for Even Employee IDs. To find even WORKER_IDs, you need to check for a remainder of 0 when dividing by 2
    SELECT
    WORKER_ID,
    FIRST_NAME,
    SALARY
FROM
    Worker
WHERE
    MOD(WORKER_ID, 2) = 0;
    
    -- Query to Find Employees with Higher Salary than Manager. The query below uses a self-join to compare each employee's salary to the salary of their manager
    SELECT
    E.FIRST_NAME,
    E.SALARY,
    E.DEPARTMENT,
    M.FIRST_NAME AS Manager_Name,
    M.SALARY AS Manager_Salary
FROM
    Worker AS E -- E for Employee
JOIN
    Worker AS M -- M for Manager
ON
    E.DEPARTMENT = M.DEPARTMENT
JOIN
    Title AS T
ON
    M.WORKER_ID = T.WORKER_REF_ID
WHERE
    T.WORKER_TITLE = 'Manager' AND E.SALARY > M.SALARY;
    
    -- To calculate the sum of salaries for each department, you need to use the SUM() aggregate function along with the GROUP BY clause. This will group all employees by their department and then sum their salaries.
    SELECT
    DEPARTMENT,
    SUM(SALARY) AS Total_Salary
FROM
    Worker
GROUP BY
    DEPARTMENT;
    
    -- A SQL query to find an employee's name and their manager's name from a single table requires a self-join. 
    ALTER TABLE Worker
ADD COLUMN MANAGER_ID INT;
    UPDATE Worker SET MANAGER_ID = 3 WHERE WORKER_ID = 1; -- Monika is managed by Vishal (HR)
UPDATE Worker SET MANAGER_ID = 4 WHERE WORKER_ID = 2; -- Niharika is managed by Amitabh (Admin)
UPDATE Worker SET MANAGER_ID = 4 WHERE WORKER_ID = 5; -- Vivek is managed by Amitabh (Admin)
UPDATE Worker SET MANAGER_ID = 4 WHERE WORKER_ID = 8; -- Geetika is managed by Amitabh (Admin)
UPDATE Worker SET MANAGER_ID = 6 WHERE WORKER_ID = 7; -- Satish is managed by Vipul (Account)
UPDATE Worker SET MANAGER_ID = NULL WHERE WORKER_ID = 3; -- Vishal is a top-level manager
UPDATE Worker SET MANAGER_ID = NULL WHERE WORKER_ID = 4; -- Amitabh is a top-level manager
UPDATE Worker SET MANAGER_ID = NULL WHERE WORKER_ID = 6; -- Vipul is a top-level manager
    SELECT
    E.FIRST_NAME AS Employee_Name,
    M.FIRST_NAME AS Manager_Name
FROM
    Worker AS E -- E for Employee
JOIN
    Worker AS M -- M for Manager
ON
    E.MANAGER_ID = M.WORKER_ID;
    
    -- To find duplicate employee names, you can use the GROUP BY clause with the COUNT() aggregate function, and then filter the results with the HAVING clause
    SELECT
    FIRST_NAME,
    COUNT(FIRST_NAME) AS Name_Count
FROM
    Worker
GROUP BY
    FIRST_NAME
HAVING
    COUNT(FIRST_NAME) > 1;