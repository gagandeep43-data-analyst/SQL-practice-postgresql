CREATE TABLE employees(
employee_id INTEGER PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
department_id INTEGER
);
SELECT*FROM employees;
INSERT INTO employees(employee_id,first_name,last_name,department_id)
	VALUES(1,'rahul','sharma',101),
	(2,'priya','mehta',102),
	(3,'ankit','verma',103),
	(4,'simran','kaur',NULL),
	(5,'aman','singh',101);

CREATE TABLE departments(
department_id INTEGER PRIMARY KEY,
department_name VARCHAR(50)
);
SELECT*FROM departments;
INSERT INTO departments(department_id,department_name)
	VALUES(101,'SALES'),
	(102,'MARKITING'),
	(103,'IT'),
	(104,'HR');
-- inner join
SELECT 	e.employee_id,e.first_name,e.last_name,d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

SELECT e.first_name,e.last_name,d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id WHERE d.department_name='SALES';
-- left join
SELECT 	e.employee_id,e.first_name,e.last_name,d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;

SELECT 	e.employee_id,e.first_name,e.last_name,d.department_id
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;
-- RIGHT JOIN
SELECT 	e.employee_id,e.first_name,e.last_name,d.department_id,department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;

SELECT d.department_id,d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id
WHERE e.employee_id IS NULL;
-- self join
SELECT
e1.first_name AS employee_name1,
e2.first_name AS employee_name2
FROM employees e1
INNER JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id <> e2.employee_id;

SELECT
e1.first_name AS employee_name1,
e2.first_name AS employee_name2
FROM employees e1
INNER JOIN employees e2
ON e1.department_id = e2.department_id;
-- full outer join
SELECT 	e.employee_id,e.first_name,e.last_name,d.department_id,department_name
FROM employees e
FULL OUTER JOIN departments d
ON e.department_id = d.department_id;

SELECT 	e.employee_id,e.first_name,e.last_name,d.department_id,d.department_id,department_name
FROM employees e
FULL OUTER JOIN departments d
ON e.department_id = d.department_id
WHERE e.employee_id IS NULL
	OR d.department_id IS NULL;
-- cross join
SELECT e.first_name,e.last_name,department_name
FROM employees e
CROSS JOIN departments d;

SELECT 	e.employee_id,e.first_name,d.department_id,department_name
FROM employees e
CROSS JOIN departments d;

 