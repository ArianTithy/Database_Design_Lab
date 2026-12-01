--5. Question and Query: Find the minimum salary of each department and display only those departments whose minimum salary is 45,000 or more.
--8.Question and Query: Find employees with a salary greater than any salary in department 2.
SELECT name, salary
FROM Employee
WHERE salary > ANY (SELECT salary FROM Employee WHERE dept_id = 2);
--(i can also write this instead of any) SELECT MIN (SALARY) FROM EMPLOYEE group by....

--Lab TAsk
--1
SELECT AVG(salary) AS Avg_Salary
FROM Employee
WHERE name LIKE 'A%';

--2. Find the total budget of departments where budget is greater than 14800
SELECT SUM(budget) AS Total_Budget
FROM Department
WHERE budget > 14800;

--3. Find the lowest and highest salaries among employees whose salary is greater than 22.
SELECT MIN(salary) AS Min_Salary,
       MAX(salary) AS Max_Salary
FROM Employee
WHERE salary > 22;

--4.Count the number of employees whose name length is equal to 5.
SELECT COUNT(emp_id) AS Emp_Count
FROM Employee
WHERE LENGTH(name) = 5;

--5.Find the minimum salary of each department and display only those departments whose minimum salary is ≥ 48000 
SELECT dept_id, MIN(salary) AS Min_Salary
FROM Employee
GROUP BY dept_id
HAVING MIN(salary) >= 48000;

--6.Find employees who earn more than 80000.
SELECT name, salary
FROM Employee
WHERE salary > 80000;

--7.Find departments where the average salary is above 1480
SELECT dept_id, AVG(salary) AS Avg_Salary
FROM Employee
GROUP BY dept_id
HAVING AVG(salary) > 1480;

--8. Find employees with salary greater than ANY salary in the department equal to 4
SELECT name, salary
FROM Employee
WHERE salary > ANY (SELECT salary FROM Employee WHERE dept_id = 4);

--9.Find employees with salary greater than ALL salaries in the department equal to 4
SELECT name, salary
FROM Employee
WHERE salary > ALL (SELECT salary FROM Employee WHERE dept_id = 4 );



