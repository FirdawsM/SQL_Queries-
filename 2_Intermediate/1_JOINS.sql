-- JOINS HAVING COMMON COLUMN
-- Inner JOINS - RETURN RAWS THAT ARE THE SAME IN BOTH COLUMNS FROM BOTH TABLES 
-- OUTER JOINS - (RIGHT OUTER JOIN & LEFT OUTER JOIN) OR (RIGHT JOIN & LEFT JOIN)
-- SELF JOINS -  TYPE OF JOIN THAT TIES THE TABLE TO ITSELF 

SELECT * 
FROM parks_and_recreation.employee_demographics
;

SELECT *
FROM employee_salary
;

-- STEP 1: Inner JOINS 

SELECT * 
FROM parks_and_recreation.employee_demographics
INNER JOIN employee_salary
	ON employee_demographics.employee_id = employee_salary.employee_id 
;

-- USING ALIASING HERE 

SELECT * 
FROM parks_and_recreation.employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id 
;

SELECT dem.employee_id, age, occupation
FROM parks_and_recreation.employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id 
;


-- OUTER JOINS 
-- LEFT JOIN & RIGHT JOIN  OR ( LEFT OUTER & RIGHT OUTER)

-- LEFT JOIN
SELECT *
FROM parks_and_recreation.employee_demographics AS dem
LEFT JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id 
;


-- RIGHT JOIN

SELECT *
FROM parks_and_recreation.employee_demographics AS dem
RIGHT JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id 
;



-- SELF JOINS

SELECT *
FROM employee_salary AS sal1
JOIN employee_salary sal2
ON sal1.employee_id + 1 = sal2.employee_id
;

-- self joins matching whith secret santa that is the raws on the next (Just an experiment) on self joins  

SELECT sal1.employee_id as emp_santa, 
sal1.first_name as first_name_santa,
sal1.last_name as last_name_santa,
sal2.employee_id as emp_name,
sal2.first_name as first_name_santa,
sal2.last_name as last_name_santa
FROM employee_salary AS sal1
JOIN employee_salary sal2
	ON sal1.employee_id + 1 = sal2.employee_id

;

-- JOINING MULTIPLE TABLES TOGETHER 

SELECT *
FROM parks_and_recreation.employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id 
INNER JOIN parks_departments pd 
	ON sal.dept_id = pd.department_id
;

SELECT *
FROM parks_departments;

