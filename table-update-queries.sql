CREATE TABLE student(
	student_id INTEGER PRIMARY KEY,
	student_name VARCHAR(50),
	age INTEGER,
	city VARCHAR(50)
);
INSERT INTO student(student_id,student_name,age,city)
	VALUES(101,'gogi',28,'sirsa'),
	(102,'veena',24,'kalanwali'),
	(103,'jyoti',21,'hisar'),
	(104,'gagan',22,'gurugram'),
	(105,'raman',20,'delhi'),
	(106,'rahul',25,'bathinda');
SELECT * FROM student;
UPDATE student
SET city='kalanwali'
WHERE student_id=102;
UPDATE student
SET city='sirsa',age=22
WHERE student_id=102;
UPDATE student
SET city='sirsa'
WHERE student_id in (101,102,103);
UPDATE student
SET age=age+10
WHERE student_id=102;
UPDATE student
SET city='sirsa'
WHERE student_name LIKE 'J%';
UPDATE student
SET city='sirsa'
WHERE student_name LIKE '%g';
UPDATE student
SET city='sirsa'
WHERE student_name LIKE '%yot%';



