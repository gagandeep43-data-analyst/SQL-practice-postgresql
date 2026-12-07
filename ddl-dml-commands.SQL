CREATE TABLE marks(
	emp_id INTEGER PRIMARY KEY,
	emp_name VARCHAR(50),
	salary NUMERIC(10,2)
);
SELECT * FROM marks
ALTER TABLE marks
ADD COLUMN department VARCHAR(40)
ALTER TABLE marks
RENAME COLUMN emp_name TO employee_name
ALTER TABLE marks
RENAME COLUMN department TO dept_name	
INSERT INTO marks(emp_id,employee_name,salary,dept_name)
	VALUES(1,'gogi',200.00,'sales'),
	(2,'veeru',3000.00,'manager'),
	(3,'raman',500.00,'sales');
DELETE FROM marks
WHERE emp_id=3;
ALTER TABLE marks
DROP COLUMN dept_name;
TRUNCATE TABLE marks RESTART IDENTITY;
INSERT INTO marks(emp_id,employee_name,salary)
	VALUES(4,'gagan',600.00)
TRUNCATE TABLE marks RESTART IDENTITY