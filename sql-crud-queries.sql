CREATE TABLE girls(
g_id INTEGER PRIMARY KEY,
g_name VARCHAR(50),
salary NUMERIC(10,2),
department VARCHAR(50)
);
SELECT*FROM girls
INSERT INTO girls(g_id,g_name,salary,department)
	VALUES(1,'amit',15000,'HR'),
	(2,'Neha',20000,'IT'),
	(3,'rahul',18000,'sales'),
	(4,'ravi',22000,'IT'),
	(5,'karan',25000,'HR'),
	(6,'priya',19000,'sales');
UPDATE girls
SET department='HR'
WHERE g_id=3
UPDATE girls
SET department='IT',salary=15000
WHERE g_id=2;
UPDATE girls
SET salary='25000'
WHERE g_id in(1,2,3);
UPDATE girls
SET salary=salary+2000
where department='IT';
UPDATE girls
SET department='HR'
WHERE g_name LIKE '%riy%';
UPDATE girls
SET department='IT'
WHERE g_name LIKE '%l';
ALTER TABLE girls ALTER COLUMN salary TYPE SMALLINT;
ALTER TABLE girls ALTER COLUMN salary SET NOT NULL;
ALTER TABLE girls RENAME COLUMN g_name TO girls_name;
ALTER TABLE girls ADD CONSTRAINT salary CHECK(salary>0);
ALTER TABLE girls DROP COLUMN department;
TRUNCATE TABLE girls RESTART IDENTITY;