CREATE TABLE current_emp(
	emp_id INTEGER PRIMARY KEY,
	emp_name VARCHAR(50),
	department VARCHAR(30),
	city VARCHAR(30),
	salary NUMERIC(10,2),
	age INTEGER,
	experience INTEGER,
	email VARCHAR(80)
);
SELECT* FROM current_emp;
INSERT INTO current_emp(emp_id,emp_name,department,city,salary,age,experience,email)
	VALUES(1,'rama','IT','sirsa',45000,21,2,'ramagiri2213@gmail.com'),
	(2,'veena','HR','hisar',38000,27,4,'veena@gmail.com'),
	(3,'reenu','sales','delhi',52000,30,6,'reenu@gmail.com'),
	(4,'gagan','IT','jaipur',60000,29,4,'gagan@gmail.com'),
	(5,'gogi','finance','sirsa',42000,28,3,NULL),
	(6,'rajan','HR','bathinda',35000,26,3,'rajan@gmail.com'),
	(7,'raman','sales','hisar',50000,24,4,'raman@gmail.com'),
	(8,'harman','IT','bathinda',45000,28,5,'harman@gmail.com'),
	(9,'gurmeet','finance','sirsa',53000,26,4,NULL),
	(10,'hardik','HR','hisar',60000,29,6,NULL);
SELECT *, (salary+5000) AS bonus_amount FROM current_emp;
SELECT *, (salary-2000) AS detect_amount FROM current_emp;	
SELECT *, (salary*12) AS anualy_amount FROM current_emp;	
SELECT *, (salary/2) AS half_amount FROM current_emp;
SELECT *, (salary%2000) AS reminder_amount FROM current_emp;
SELECT* FROM current_emp
WHERE department='IT';
SELECT* FROM current_emp
WHERE salary !=45000;
SELECT* FROM current_emp
WHERE salary>50000;
SELECT* FROM current_emp
WHERE age >=28;
SELECT* ,(salary+5000) AS new_salary FROM current_emp
WHERE experience<5;
SELECT* FROM current_emp
WHERE department='IT' AND salary>50000;
SELECT* FROM current_emp
WHERE department='HR' OR department='finance';
SELECT* FROM current_emp
WHERE city!='sirsa';
SELECT* FROM current_emp
WHERE salary>45000 AND  age<30;
SELECT* FROM current_emp
WHERE city IN ('sirsa','hisar') AND salary>45000;
SELECT* FROM current_emp
WHERE salary BETWEEN 40000 AND 60000;
SELECT* FROM current_emp
WHERE experience BETWEEN 3 AND 7;
SELECT* FROM current_emp
WHERE age BETWEEN 25 AND 30;
SELECT* FROM current_emp
WHERE emp_name LIKE ('g%');
SELECT* FROM current_emp
WHERE emp_name LIKE ('%n');
SELECT* FROM current_emp
WHERE emp_name LIKE ('%ama%');
SELECT* FROM current_emp
WHERE department IN ('IT','HR','sales');
SELECT* FROM current_emp
WHERE city IN ('sirsa','hisar','delhi')
SELECT* FROM current_emp
WHERE age IN (24,27,30);
SELECT* FROM current_emp
WHERE department NOT IN ('HR','sales');
SELECT* FROM current_emp
WHERE department;













