CREATE TABLE teacher(
	emp_id SERIAL PRIMARY KEY,
	emp_name VARCHAR NOT NULL,
	salary NUMERIC(10,2) CHECK(salary>0),
	department VARCHAR DEFAULT 'genral'
);
SELECT*FROM teacher
INSERT INTO teacher(emp_name,salary,department)
	VALUES('raman',2000.00,'sales'),
	('reenu',2100.00,'sales'),
	('rajan',35000.00,'finacial'),
	('harman',22000.00,'management');
TRUNCATE TABLE teacher RESTART IDENTITY;	
INSERT INTO teacher(emp_id,emp_name,salary)
	VALUES(5,'ruhi',67000.00)
DROP TABLE teacher;	