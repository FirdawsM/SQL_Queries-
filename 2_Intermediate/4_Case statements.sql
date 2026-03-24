-- Case statements 


SELECT first_name,
 last_name, 
 age,
 CASE 
	WHEN age <= 30 THEN 'Young'
    WHEN age BETWEEN 31 AND 50 THEN 'OLD'
	WHEN age >= 51 THEN 'Really OLD'
    END as age_bracket
FROM parks_and_recreation.employee_demographics
;

-- Pay Increase and Bonus 
-- < 50000 = 5% 
-- > 50000 = 7% 
-- Finance = 10% bonus

SELECT first_name,
last_name,
salary,
occupation,
CASE 
	WHEN salary < 50000 THEN salary + (salary * 0.05)
    WHEN salary > 50000 THEN salary + (salary * 0.07)
 
END  AS new_salary,

CASE 
	 WHEN dept_id = 6 THEN salary + (salary * .10)
END as new_salary_after_Bonus
FROM employee_salary
;

SELECT *
FROM employee_salary;
SELECT *
FROM parks_departments;