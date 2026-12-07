CREATE TABLE student(
	student_id INTEGER PRIMARY KEY,
	student_name VARCHAR(50),
	age INTEGER,
	city VARCHAR(50)
);
SELECT*FROM student
INSERT INTO student(student_id,student_name,age,city)
	VALUES(101,'gogi',28,'sirsa'),
	(102,'veena',24,'kalanwali'),
	(103,'jyoti',21,'hisar'),
	(104,'gagan',22,'gurugram'),
	(105,'kamal',35,'delhi'),
	(106,'kiran',29,'bathinda');