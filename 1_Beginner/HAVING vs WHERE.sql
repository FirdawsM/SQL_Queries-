-- HAVING vs WHERE

SELECT gender, AVG(age)
FROM employee_demographics
WHERE AVG(age) > 40 -- Error Code: 1111. Invalid use of group function
GROUP BY gender
;

-- INSTEAD WE USE HAVING 

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40 -- DECLARED AFTER GROUP BY 
;

-- USING BOTH WHERE AND HAVING CLAUSE

SELECT occupation, AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING AVG(salary) > 75000
;
