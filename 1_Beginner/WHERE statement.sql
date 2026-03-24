-- WHERE CLAUSE

SELECT *
FROM employee_salary
WHERE first_name = "Leslie";

SELECT *
FROM employee_salary
WHERE salary <= 50000;

SELECT *
FROM employee_demographics
WHERE gender != 'female'
;

SELECT * 
FROM employee_demographics
WHERE birth_date > '1985-01-01'
;

-- AND OR NOT -- LOGICAL OPERATORS 

SELECT * 
FROM employee_demographics
WHERE birth_date > '1985-01-01'
AND gender = 'male' -- both that date and that gender
;

SELECT * 
FROM employee_demographics
WHERE birth_date > '1985-01-01'
OR gender = 'male' -- either the date or gender should be true
;

SELECT * 
FROM employee_demographics
WHERE birth_date > '1985-01-01'
OR NOT gender = 'male' -- either the date or one that satisfies not male i.e female 
;

SELECT *
FROM employee_demographics 
WHERE first_name = 'Leslie' AND age = 44 -- sepesifically that name and that age 
;

SELECT *
FROM employee_demographics 
WHERE (first_name = 'Leslie' AND age = 44) OR age > 30
;

-- LIKE STATEMENT 
-- % and _

SELECT *
FROM employee_demographics 
WHERE first_name LIKE 'er%' -- anything that starts in first_name with er 
;

SELECT *
FROM employee_demographics 
WHERE first_name LIKE '%er%' -- with anything at the start and anything at the end just a first_name with er 
;

SELECT *
FROM employee_demographics 
WHERE first_name LIKE 'a%'-- anything starting with a 
;

SELECT *
FROM employee_demographics 
WHERE first_name LIKE 'a__'-- anything starting with a and with 2 characters after it ANN which is a _ _
;

SELECT *
FROM employee_demographics 
WHERE first_name LIKE 'a___'-- anything starting with a and with 3 characters after it ANDY which is a _ _ _
;

SELECT *
FROM employee_demographics 
WHERE first_name LIKE 'a___%'-- anything starting with a and with 3 characters anything coming after it after it ANDY AND APRIL which is a _ _ _ % 
;

SELECT *
FROM employee_demographics 
WHERE birth_date LIKE '1989%'-- anything starting with a bithdate on 1989
;