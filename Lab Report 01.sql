--Part A: Table Creation and Data Manipulation
--A1. Create a database named Hospital_2024100000148, show all databases and select it for use.
CREATE DATABASE Hospital_2024100000148;
SHOW DATABASES;

--A2. Create the Ward table with ward_id as PRIMARY KEY, ward_name as NOT NULL and a CHECK constraint so that budget is at least 200000. Show all tables.
CREATE TABLE Ward (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(50) NOT NULL,
    block VARCHAR(50),
    budget INT CHECK (budget >= 200000)
);
--A3. Create the Doctor table with doc_id as PRIMARY KEY, doc_name as NOT NULL and ward_id as a FOREIGN KEY referencing Ward(ward_id). Describe the table.
CREATE TABLE Doctor (
    doc_id INT PRIMARY KEY,
    doc_name VARCHAR(50) NOT NULL,
    fee INT,
    ward_id INT,
    FOREIGN KEY (ward_id) REFERENCES Ward(ward_id)
);
--A4. Insert all 6 rows into the Ward table using a single INSERT statement.
INSERT INTO Ward (ward_id, ward_name, block, budget) VALUES
(1, 'Cardiology', 'Block-A', 900000),
(2, 'Neurology', 'Block-B', 750000),
(3, 'Pediatrics', 'Block-A', 500000),
(4, 'Orthopedics', 'Block-C', 348000),
(5, 'Emergency', 'Block-B', NULL),
(6, 'Dermatology', 'Block-C', 250000);

SELECT * FROM Ward;
--A5. Insert all 10 rows into the Doctor table using a single INSERT statement.
INSERT INTO Doctor (doc_id, doc_name, fee, ward_id) VALUES
(201, 'Ayesha', 1500, 1),
(202, 'Tanvir', 1200, 2),
(203, 'Sadia', 800, 3),
(204, 'Imran', 2000, 1),
(205, 'Nusrat', NULL, 5),
(206, 'Shafin', 1000, 3),
(207, 'Mitu', 1800, 2),
(208, 'Rakib', 600, 6),
(209, 'Farhan', 1400, 4),
(210, 'Arian', 1480, 4);

SELECT * FROM Doctor;
--A6. Insert (7, 'Radiology', 'Block-D', 150000) into the Ward table and show the result.
INSERT INTO Ward (ward_id, ward_name, block, budget) VALUES
(7, 'Radiology', 'Block-D', 150000) ;

SELECT * FROM Ward;
--A7. Update the fee of Tanvir to 1200 + (8 × 100).
UPDATE Doctor
SET fee = 1200 + (8 * 100)
WHERE doc_name = 'Tanvir';

SELECT * FROM Doctor;
--A8. Increase the budget of Pediatrics by 48 × 1000.
UPDATE Ward
SET budget = budget + (48 * 1000)
WHERE ward_name = 'Pediatrics';

SELECT * FROM Ward;

--A9. The Dermatology ward is being closed.
--(a) Delete ward 6 from the Ward table directly and show the result.
DELETE FROM Ward
WHERE ward_id = 6;

SELECT * FROM Ward;
--(b) Delete all doctors whose fee is less than 700.
DELETE FROM Doctor
WHERE fee < 700;

SELECT * FROM Doctor;
--(c) Delete all wards whose budget is less than 260000 and show the Ward table.
DELETE FROM Ward
WHERE budget < 260000;

SELECT * FROM Ward;
--A10. Add a column head_doctor VARCHAR(50) to the Ward table and set Arian as the head doctor of ward 4.
ALTER TABLE Ward ADD (head_doctor VARCHAR(50)); 
UPDATE Ward
SET head_doctor = 'Arian'
WHERE ward_id = 4;

SELECT * FROM Ward;

--A11. Modify the block column of the Ward table to VARCHAR(100).
ALTER TABLE Ward MODIFY block VARCHAR(100);
SELECT * FROM Ward;
SHOW CREATE TABLE WARD;

--A12. Add a constraint named chk_fee_max on the Doctor table so that fee is at most 5000. Check it by inserting (211, 'Zubair', 6000, 1).
ALTER TABLE Doctor ADD CONSTRAINT chk_fee_max CHECK (fee <= 5000);

INSERT INTO Doctor
VALUES (211, 'Zubair', 6000, 1);

--A13. Drop the constraint chk_fee_max and insert (211, 'Zubair', 6000, 1) again.
ALTER TABLE Doctor DROP CONSTRAINT chk_fee_max;
INSERT INTO Doctor (doc_id, doc_name, fee, ward_id) VALUES 
(211, 'Zubair', 6000, 1);

SELECT * FROM Doctor;
--A14. Drop the head_doctor column from the Ward table.
ALTER TABLE Ward DROP COLUMN head_doctor;
SELECT * FROM Ward;

--Part B: Basic SQL Queries with Operators
--B1. Show all columns from the Doctor table.
SELECT * FROM Doctor;

--B2. Find doctors with a fee greater than 1200 + (D × 50).
SELECT * FROM Doctor
WHERE fee > (1200 + (8 * 50));

--B3. Find doctors with a fee less than 1500.
SELECT * FROM Doctor
WHERE fee < 1500;

--B4. Find doctors with a fee less than or equal to 1000.
SELECT * FROM Doctor
WHERE fee <= 1000;
--B5. Find the doctor whose name is Arian.
SELECT * FROM Doctor
WHERE doc_name = 'Arian';

--B6. Find doctors whose names start with A or 'S'.
SELECT * FROM Doctor
WHERE doc_name LIKE 'A%' OR doc_name LIKE 'S%';

--B7. Find doctors whose names contain r.
SELECT * FROM Doctor
WHERE doc_name LIKE '%r%';
--B8. Find wards with a budget greater than or equal to 500000.
SELECT * FROM Ward
WHERE budget >= 500000;

--B9. Show all wards in 'Block-A' sorted by budget in descending order.
SELECT * FROM Ward
WHERE block = 'Block-A'
ORDER BY budget DESC;

--B10. Sort all doctors by name in ascending order.
SELECT * FROM Doctor
ORDER BY doc_name ASC;

--Part C: Advanced Filtering and Limits
--C1. Find wards with a budget between 300000 and 500000 + (48 × 5000).
SELECT * FROM Ward
WHERE budget BETWEEN 300000 AND (500000 + (48 * 5000));

--C2. Find doctors with ward_id in (1, 4).
SELECT * FROM Doctor
WHERE ward_id IN (1, 4);

--C3. Find doctors with a NULL fee.
SELECT * FROM Doctor
WHERE fee IS NULL;

--C4. Show the top 4 doctors by fee (exclude NULL fees).
SELECT * FROM Doctor
WHERE fee IS NOT NULL
ORDER BY fee DESC
LIMIT 4;

--C5. Show the 2 doctors with the lowest fee (exclude NULL fees).
SELECT * FROM Doctor
WHERE fee IS NOT NULL
ORDER BY fee ASC
LIMIT 2;

--C6. Find doctors with a fee not between 800 and 1500.
SELECT * FROM Doctor
WHERE fee NOT BETWEEN 800 AND 1500;

--C7. Find doctors with ward_id not in (2, 4)
SELECT * FROM Doctor
WHERE ward_id NOT IN (2, 4);

--C8. Find wards with a budget not between 400000 and 800000.
SELECT * FROM Ward
WHERE budget NOT BETWEEN 400000 AND 800000;

--Part D: Aggregate Functions and Subqueries
--D1. Calculate the average fee of all doctors.
SELECT AVG(fee) AS average_fee
FROM Doctor;

--D2. Find the total budget of all wards.
SELECT SUM(budget) AS total_budget
FROM Ward;

--D3. Find the lowest and highest fees in one query.
SELECT
    MIN(fee) AS lowest_fee,
    MAX(fee) AS highest_fee
FROM Doctor;
    
--D4. Show COUNT(doc_id) and COUNT(fee) from the Doctor table in one query.
SELECT
    COUNT(doc_id) AS total_doctors,
    COUNT(fee) AS doctors_with_fee
FROM Doctor;

--D5. Show the number of doctors and the average fee of each ward.
SELECT
    ward_id,
    COUNT(doc_id) AS total_doctors,
    AVG(fee) AS average_fee
FROM Doctor
GROUP BY ward_id;

--D6. Find the minimum fee of each ward and display only those wards whose minimum fee is at least 500 + (8 × 50).
SELECT
    ward_id,
    MIN(fee) AS minimum_fee
FROM Doctor
GROUP BY ward_id
HAVING MIN(fee) >= (500 + (8 * 50));

--D7. Find the wards that have 2 or more doctors.
SELECT
    ward_id,
    COUNT(doc_id) AS total_doctors
FROM Doctor
GROUP BY ward_id
HAVING COUNT(doc_id) >= 2;

--D8. Find doctors who earn more than the average fee.
SELECT * FROM Doctor
WHERE fee > (
    SELECT AVG(fee)
    FROM Doctor
);

--D9. Find the names of wards where the maximum fee is above 1500.
SELECT w.ward_name
FROM Ward w
JOIN Doctor d
ON w.ward_id = d.ward_id
GROUP BY w.ward_id, w.ward_name
HAVING MAX(d.fee) > 1500;

--D10. Find doctors with a fee greater than ANY fee in ward 2.
SELECT * FROM Doctor
WHERE fee > ANY ( SELECT fee FROM Doctor WHERE ward_id = 2 );

--D11. Find doctors with a fee greater than ALL fees in ward 4. 
SELECT * FROM Doctor
WHERE fee > ALL ( SELECT fee FROM Doctor WHERE ward_id = 4 );

--D12. Show the ward_id and average fee of wards whose average fee is higher than the overall average fee, sorted in descending order, top 2 only.
SELECT
    ward_id,
    AVG(fee) AS average_fee
FROM Doctor
GROUP BY ward_id
HAVING AVG(fee) > (
    SELECT AVG(fee)
    FROM Doctor
)
ORDER BY average_fee DESC
LIMIT 2;


















