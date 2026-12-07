CREATE TABLE gagan(
emp_id INTEGER PRIMARY KEY,
emp_name VARCHAR(50),
department VARCHAR(50),
salary NUMERIC(10,2),
city VARCHAR(50),
gender VARCHAR(10)
);
INSERT INTO gagan VALUES
(1,'AMAN','IT',5000,'DELHI','MALE'),
(2,'PRIYA','HR',35000,'MUMBAI','FEMALE'),
(3,'RAHUL','IT',60000,'DELHI','MALE'),
(4,'NEHA','SALES',40000,'CHANDIGARH','FEMALE'),
(5,'SIMARAN','HR',45000,'MUMBAI','FEMALE'),
(6,'KARAN','HR',55000,'CHANDIGARH','MALE'),
(7,'POOJA','SALES',30000,'DELHI','FEMALE'),
(8,'ARJUN','FINANCE',65000,'MUMBAI','MALE'),
(9,'RIYA','IT',70000,'DELHI','FEMALE'),
(10,'MOHIT','FINANCE',50000,'CHANDIGARH','MALE'),
(11,'ANJALI','SALES',45000,'MUMBAI','FEMALE'),
(12,'VIAKS','HR',40000,'DELHI','MALE'),
(13,'KAVITA','IT',48000,'MUMBAI','FEMALE'),
(14,'DEEPAK','FINANCE',55000,'DELHI','MALE'),
(15,'NISHA','SALES',50000,'CHANDIGARH','FEMALE');
SELECT*FROM gagan;

-- 
SELECT department,COUNT(*) AS total_emp
FROM gagan
GROUP BY department;
-- 
SELECT department,AVG(salary) AS average_salary
FROM gagan
GROUP BY department;
-- 
SELECT department,COUNT(*) AS total_emp
FROM gagan
GROUP BY department
HAVING COUNT(*)>3;
-- 
SELECT department,AVG(salary) AS average_salary
FROM gagan
GROUP BY department
HAVING AVG(salary)>45000;
-- 
SELECT city,COUNT(*) AS female_count
FROM gagan
WHERE gender='FEMALE'
GROUP BY city
HAVING COUNT(*)>3;





