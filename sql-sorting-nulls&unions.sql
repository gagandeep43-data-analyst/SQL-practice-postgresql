DROP TABLE rama;
CREATE TABLE rama(
	emp_id INTEGER PRIMARY KEY,
	emp_name VARCHAR(50),
	department VARCHAR(30),
	city VARCHAR(30),
	salary NUMERIC(10,2),
	age INTEGER,
	experience INTEGER,
	email VARCHAR(80)
);
SELECT * FROM rama;
INSERT INTO rama(emp_id,emp_name,department,city,salary,age,experience,email)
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
SELECT * FROM rama
WHERE email IS NULL;
SELECT * FROM rama
WHERE email IS NOT NULL;
SELECT * FROM rama
WHERE email IS NULL;
SELECT * FROM rama
ORDER BY salary ASC
LIMIT 5;
SELECT * FROM rama
ORDER BY salary DESC
LIMIT 5;
SELECT * FROM rama
ORDER BY emp_name ASC;
SELECT * FROM rama
ORDER BY salary DESC, department ASC;
SELECT * FROM rama
ORDER BY emp_id
LIMIT 5;
SELECT * FROM rama
ORDER BY salary DESC
LIMIT 3;
SELECT * FROM rama
ORDER BY salary ASC
LIMIT 2;
SELECT * FROM rama
ORDER BY experience DESC
LIMIT 5;
SELECT * FROM rama
SELECT DISTINCT department FR
CREATE TABLE gagan(
	emp_id INTEGER PRIMARY KEY,
	emp_name VARCHAR(50),
	department VARCHAR(30),
	city VARCHAR(30),
	salary NUMERIC(10,2),
	age INTEGER,
	experience INTEGER,
	email VARCHAR(80)
);
SELECT * FROM gagan;
INSERT INTO gagan(emp_id,emp_name,department,city,salary,age,experience,email)
	VALUES(1,'rama','IT','sirsa',45000,21,2,'ramagiri2213@gmail.com'),
	(2,'veena','HR','hisar',38000,27,4,'veena@gmail.com'),
	(13,'reenw','sales','delhi',520000,30,6,NULL),
	(14,'gagfn','IT','jaipur',60000,20,4,'gagan@gmail.com'),
	(15,'gogie','finance','sirsa',420000,28,3,NULL),
	(16,'rajan','HR','bathinda',35000,36,3,'rajan@gmail.com');
TRUNCATE TABLE gagan;
SELECT emp_name FROM rama
UNION
SELECT emp_name FROM gagan;
SELECT department FROM rama
UNION
SELECT department FROM gagan;
SELECT emp_name FROM rama
UNION ALL
SELECT emp_name FROM gagan;
SELECT department FROM rama
UNION ALL
SELECT department FROM gagan;
SELECT emp_name FROM rama
INTERSECT
SELECT emp_name FROM gagan;
SELECT department FROM rama
INTERSECT
SELECT department FROM gagan;
SELECT emp_name FROM rama
EXCEPT
SELECT emp_name FROM gagan;
SELECT emp_name FROM gagan
EXCEPT
SELECT emp_name FROM rama;
SELECT * FROM rama
ORDER BY salary DESC,email IS NULL
LIMIT 3;
SELECT * FROM rama
WHERE salary BETWEEN 45000 AND 70000 AND department IN('IT','sales')
SELECT * FROM rama
WHERE emp_name LIKE('r%') OR emp_name LIKE ('g%') AND salary>40000;
SELECT department FROM rama
UNION
SELECT department FROM gagan;
SELECT * FROM rama
WHERE department IN('HR','finance') AND salary<50000;
SELECT emp_name FROM rama 
UNION ALL
SELECT * FROM gagan
ORDER BY emp_name ASC;
-- SUM,AVERAGE,COUNT,MAX,MIN
SELECT COUNT(*) AS TOTAL_SALARY FROM gagan
WHERE department IN('IT','sales','HR','finance');




