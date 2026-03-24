-- GROUP BY 
SELECT *
FROM employee_demographics
;

SELECT gender 
FROM employee_demographics
;

SELECT gender 
FROM employee_demographics
GROUP BY gender
;

SELECT occupation, AVG(salary) 
FROM employee_salary
GROUP BY occupation, salary
;

SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age) 
FROM employee_demographics
GROUP BY gender
;

-- ORDER BY

SELECT * 
FROM employee_demographics
ORDER BY first_name DESC -- ORDER BY ASC (ASSENDING), DESC (DESCENDING)
;

SELECT * 
FROM employee_demographics
ORDER BY gender, age DESC  -- ORDER BY ASC (ASSENDING), DESC (DESCENDING)
;

SELECT * 
FROM employee_demographics
ORDER BY age DESC, gender  -- ORDER BY ASC (ASSENDING), DESC (DESCENDING) HERE ONLY AGE IS CONSIDERED 
;

-- USING COLUMN POSITIONS HERE NOT RECOMMENDED THOUGH
 
SELECT * 
FROM employee_demographics
ORDER BY 5, 4   -- POSITION OF THE COLUMNS AND NOT THEIR NAMES 
;