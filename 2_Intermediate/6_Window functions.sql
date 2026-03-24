-- Window functions ( like a group by except they dont roll everything in the same row as they each maintain their own unique raws)

-- e.g group by 
SELECT gender, AVG(salary) avg_salary
FROM employee_demographics dem
JOIN employee_salary sal
ON dem.employee_id = sal.employee_id
GROUP BY gender
;


-- WIndow function
SELECT dem.first_name,
dem.last_name, 
gender,
AVG(salary) OVER (partition by gender)
FROM employee_demographics dem
JOIN employee_salary sal
ON dem.employee_id = sal.employee_id

;


-- WIndow function example 2 WITH ROLLING TOTAL
SELECT dem.first_name, 
dem.last_name, 
gender, 
salary,
SUM(salary) OVER (partition by gender ORDER BY dem.employee_id) AS Rolling_Total
FROM employee_demographics dem
JOIN employee_salary sal
ON dem.employee_id = sal.employee_id

;

-- RANKING BY SALARY
SELECT dem.employee_id, 
dem.first_name, 
dem.last_name, 
gender, 
salary,
ROW_NUMBER() OVER(partition by gender order by salary DESC) AS raw_num, 
RANK( )OVER(partition by gender order by salary DESC) AS rank_num,
DENSE_RANK( )OVER(partition by gender order by salary DESC) AS DENSE_rank_num

FROM employee_demographics dem
JOIN employee_salary sal
ON dem.employee_id = sal.employee_id

;