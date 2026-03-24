# Topic SELECT ALL
SELECT *
FROM parks_and_recreation.employee_demographics;

# Topic SELECT FROM DATABASE ON those list of columns
SELECT first_name, last_name, birth_date
FROM parks_and_recreation.employee_demographics;

# Topic Performing arithmetic on columns 
SELECT first_name,
 last_name, 
 birth_date,
 age,
 (age + 10) * 10
FROM parks_and_recreation.employee_demographics;
# PEMDAS (Parenthesis, Exponent, Multiplication, Division, Addition, Subtraction)

# Topic Distinct 
SELECT  gender
FROM parks_and_recreation.employee_demographics;

SELECT DISTINCT gender
FROM parks_and_recreation.employee_demographics;