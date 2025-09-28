CREATE DATABASE LEADLAG;
USE LEADLAG;
-- Create a new table named 'bookings'
CREATE TABLE bookings (
c_id INT,
start_date DATE,
end_date DATE
);

-- Insert the provided data into the 'bookings' table
INSERT INTO bookings (c_id, start_date, end_date) VALUES
(1, '2015-02-01', '2015-02-04'),
(2, '2015-02-02', '2015-02-05'),
(3, '2015-02-03', '2015-02-07'),
(4, '2015-02-04', '2015-02-06'),
(5, '2015-02-06', '2015-02-09'),
(6, '2015-02-08', '2015-02-10'),
(7, '2015-02-10', '2015-02-11');

-- SELECT * from bookings;
-- Query1 to find no of days as per article query printed SELECT c_id, 
       -- start_date, 
       -- end_date, 
       -- DATEDIFF(LEAD(start_date) OVER (ORDER BY start_date), end_date) + 1 AS no_of_days 
-- FROM bookings;

-- Query for LAG function
SELECT 
    c_id, 
    start_date, 
    end_date, 
    LAG(end_date) OVER (ORDER BY start_date) AS prev_end_date,
    DATEDIFF(start_date, LAG(end_date) OVER (ORDER BY start_date)) AS gap_days
FROM bookings;


