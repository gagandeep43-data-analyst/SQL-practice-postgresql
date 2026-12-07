CREATE TABLE girls(
g_id SERIAL PRIMARY KEY,
g_name VARCHAR(50),
salary NUMERIC(10,2),
department VARCHAR(50)
);
SELECT*FROM girls
INSERT INTO girls(g_name,salary,department)
	VALUES('neetu',2000.00,'sales'),
	('geeta',3000.00,'sales'),
	('reenu',25000.00,'finace'),
	('kabita',28000.00,'manager'),
	('babita',35000.00,'fiance');
DROP TABLE girls;	