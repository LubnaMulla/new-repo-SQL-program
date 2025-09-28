CREATE DATABASE StoredP;
USE StoredP;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(255),
    ContactName VARCHAR(255),
    Country VARCHAR(255)
);
INSERT INTO Customers (CustomerID, CustomerName, ContactName, Country)
VALUES
    (1, 'Shubham', 'Thakur', 'India'),
    (2, 'Aman', 'Chopra', 'Australia'),
    (3, 'Naveen', 'Tulasi', 'Sri Lanka'),
    (4, 'Aditya', 'Arpan', 'Austria'),
    (5, 'Nishant', 'Jain', 'Spain');
    
    -- SELECT * from Customers;
    
-- Change the delimiter to allow the entire procedure to be defined as a single statement
DELIMITER $$

-- Create a stored procedure named "GetCustomersByCountry"
CREATE PROCEDURE GetCustomersByCountry (IN p_Country VARCHAR(50))
BEGIN
    SELECT CustomerName, ContactName
    FROM Customers
    WHERE Country = p_Country;
END$$

-- Reset the delimiter back to the default
DELIMITER ;

-- Execute the stored procedure with parameter "Sri lanka"
CALL GetCustomersByCountry('Sri lanka');

