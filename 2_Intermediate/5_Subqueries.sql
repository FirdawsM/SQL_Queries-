 -- Subqueries ( query within a query )
SELECT * 
FROM employee_demographics
WHERE employee_id IN 
		( SELECT employee_id 
				FROM employee_salary
                WHERE dept_id = 1)
;

-- using subquery in a select statement 
SELECT first_name, salary, 
		( SELECT AVG ( salary)
        FROM employee_salary)
FROM employee_salary

;

SELECT gender, avg(age), max(age), min(age), COUNT(age)
FROM employee_demographics
GROUP BY gender 
;

SELECT  avg (`max(age)`) as average_age
FROM (SELECT gender, avg(age), max(age), min(age), COUNT(age)
FROM employee_demographics
GROUP BY gender) As agg_table
-- GROUP BY gender
;