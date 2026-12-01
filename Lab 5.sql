--5. Question and Query: Find the minimum salary of each department and display only those departments whose minimum salary is 45,000 or more.
--8.Question and Query: Find employees with a salary greater than any salary in department 2.
SELECT name, salary
FROM Employee
WHERE salary > ANY (SELECT salary FROM Employee WHERE dept_id = 2);
--(i can also write this instead of any) SELECT MIN (SALARY) FROM EMPLOYEE group by....
