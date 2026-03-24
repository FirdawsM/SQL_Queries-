-- Temporary Tables advaced SQL
-- (Temp tables are only visible in the session that they were created in once session is closed the tables are lost)

-- First way to create a Temp table 
CREATE TEMPORARY TABLE temp_table
(
first_name varchar(50),
last_name varchar(50),
favorite_book varchar (100)
);

SELECT * 
FROM temp_table
;

insert INTO temp_table
VALUES ('Firdaws', 'Alnuur', 'HellBound With You')s
;


-- Second way to create this (Recomended)
-- starting from this table 
SELECT * 
FROM employee_salary
;
-- creating the temp table 
CREATE TEMPORARY TABLE Salary_over_50K
SELECT *
FROM employee_salary
WHERE salary >= 50000
;

SELECT * 
FROM Salary_over_50K
;
