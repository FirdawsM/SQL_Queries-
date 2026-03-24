-- UNIONS 
-- COMBINES RAWS FROM SEPERATE TABLES (USING ONE SELECT STATEMENT TO COMBINE ANOTHER SELECT STATEMENT )

SELECT age, gender 
FROM parks_and_recreation.employee_demographics
UNION -- from salary table you combine the first and last names 
SELECT first_name, last_name
FROM employee_salary 
;

SELECT first_name, last_name
FROM parks_and_recreation.employee_demographics
UNION DISTINCT -- WITH NO DUPLICATES 
SELECT first_name, last_name
FROM employee_salary 
;

SELECT first_name, last_name
FROM parks_and_recreation.employee_demographics
UNION ALL -- ALL RESULTS WITHOUT REMOVING ALL THE DUPLICATES  
SELECT first_name, last_name
FROM employee_salary 
;

SELECT first_name, last_name, 'Old Man' as label
FROM parks_and_recreation.employee_demographics
WHERE age > 40  AND gender = 'male'
UNION 
SELECT first_name, last_name, 'Old Lady' as label
FROM parks_and_recreation.employee_demographics
WHERE age > 40  AND gender = 'female'
UNION 
 SELECT first_name, last_name, 'HIGHLY PAID EMPLOYEE' as label
FROM employee_salary
WHERE salary > 70000 

ORDER BY first_name, first_name
;