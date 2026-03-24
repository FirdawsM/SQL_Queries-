-- STRING FUNCTIONS 

-- LENGTH

SELECT LENGTH ('skyfall');

-- LENGTH first_name 

SELECT first_name, LENGTH(first_name) 
FROM employee_demographics
ORDER BY 2;

-- UPPER & LOWER CASE 

SELECT UPPER ('sky');
SELECT LOWER ('SKY');

SELECT first_name, UPPER (first_name) 
FROM employee_demographics
;

-- TRIM
-- LEFT TRIM  -- LTRIM
-- RIGHT TRIM -- RTRIM

SELECT TRIM('              SKY            '); 
SELECT LTRIM('             SKY             '); 
SELECT RTRIM('             SKY             '); 

SELECT first_name, LEFT(first_name, 4)
FROM employee_demographics
;

-- SUBSTRING 


SELECT first_name, 
LEFT(first_name, 4),
RIGHT(first_name, 4),
SUBSTRING(first_name,3,2), -- starting at position 3 of the first name then take the 2 characters from that position 
birth_date, 
SUBSTRING(birth_date,6,2) -- position 6 of the string and follow 2 of the characters to get the birth month 
FROM employee_demographics
;

-- REPLACE 

SELECT first_name, REPLACE( first_name, 'A','z') -- REPLACE upper case A  with a lower case char z 
FROM employee_demographics
;

-- LOCATE 

SELECT LOCATE('M',' AMAL'); -- LOCATE M Position in the name AMAL 

SELECT first_name, LOCATE('An', first_name)
FROM employee_demographics
;

SELECT first_name, 
last_name, 
CONCAT(first_name,' ', last_name) as Full_Name
FROM employee_demographics
;

