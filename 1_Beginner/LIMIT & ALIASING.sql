-- LIMIT & ALIASING

SELECT * 
FROM parks_and_recreation.employee_demographics
ORDER BY age DESC -- AGE OF THE ELDEST ( SELECTING TOP 3) 
LIMIT 3
;

SELECT * 
FROM parks_and_recreation.employee_demographics
ORDER BY age DESC -- AGE OF THE ELDEST ( SELECTING TOP 3) 
LIMIT 2, 1 -- START IN POSITION 2 AND GO ON (SELECT ONE) RAW AFTER IT 
;

-- ALIASING 

SELECT gender, AVG (age) AS avg_age -- AS assigning the AVG(age) to a variable named avg_age
FROM employee_demographics
GROUP BY gender
HAVING avg_age > 40;
;

SELECT gender, AVG (age) avg_age -- 'AS' eliminated would still work the same its not necesarrily needed 
FROM employee_demographics
GROUP BY gender
HAVING avg_age > 40;
;
