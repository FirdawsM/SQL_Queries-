-- Stored Procedure Advanced SQL
 
-- simplest way to create it 
CREATE PROCEDURE large_salaries()
SELECT * 
FROM parks_and_recreation.employee_salary
WHERE salary >= 50000
;

CALL large_salaries(); -- (This query isnt always used)


-- having multiple queries 
DELIMITER $$
CREATE PROCEDURE large_salaries3()
BEGIN
SELECT * 
FROM parks_and_recreation.employee_salary
WHERE salary >= 50000
; -- need to add a delimiter to seperate these 2 proedures

SELECT * 
FROM parks_and_recreation.employee_salary
WHERE salary >= 10000
;
END $$
DELIMITER ;

CALL large_salaries3();

-- parameter (Variables passed as an input into stored procedures)

DELIMITER $$
CREATE PROCEDURE large_salaries4(employees_identity INT)
BEGIN
	SELECT salary
	FROM parks_and_recreation.employee_salary
    WHERE employee_id = employees_identity
	; 

END $$
DELIMITER ;

CALL large_salaries4(1);