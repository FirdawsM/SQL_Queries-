-- CTEs Advaced SQL (Comon Table Expressions) 
-- Adding in a query within a query  sort of thing 

-- This is prefered 

WITH CTE_Example AS
(
SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, MIN(salary) min_sal, COUNT(salary) count_sal
FROM employee_demographics dem
JOIN employee_salary sal

ON dem.employee_id = sal.employee_id
GROUP BY gender
)
SELECT AVG(avg_sal) -- A teporary table that is not in the database therefore this cannot be run alone 
FROM CTE_Example
;

-- not prefered as its hard to read 
SELECT AVG(avg_sal)
FROM (
SELECT gender, AVG(salary) avg_sal, MAX(salary) max_sal, MIN(salary) min_sal, COUNT(salary) count_sal
FROM employee_demographics dem
JOIN employee_salary sal
ON dem.employee_id = sal.employee_id
GROUP BY gender
)
example_subquery
;

-- Multiple CTEs in one (creating more/Joining Multiple complex Query)
WITH CTE_Example1 AS
(
SELECT employee_id, gender, birth_date
FROM employee_demographics
WHERE birth_date > '1985-01-01'
),
CTE_Example2 AS
(
SELECT employee_id, salary
FROM employee_salary
WHERE salary > 50000
)
SELECT *
FROM CTE_Example1
JOIN CTE_Example2 
	ON CTE_Example1.employee_id = CTE_Example2.employee_id
;
