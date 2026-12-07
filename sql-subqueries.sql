CREATE TABLE students(
student_id SERIAL PRIMARY KEY,
name varchar(50) NOT NULL,
branch VARCHAR(30) NOT NULL
);
DROP TABLE students;
SELECT*FROM students;
INSERT INTO students(name,bracnch)
	VALUES('rahul','CS'),
	('sneha','CS'),
	('amit','IT'),
	('priya','IT'),
	('rohan','CS'),
	('kavya','IT'),
	('arjun','CS'),
	('divya','IT');
CREATE TABLE exam_score(
score_id SERIAL PRIMARY KEY,
student_id INTEGER NOT NULL REFERENCES students(student_id),
subject VARCHAR(30)NOT NULL,
score INTEGER NOT NULL CHECK (score BETWEEN 0 AND 100),
exam_month VARCHAR(7) NOT NULL
);
INSERT INTO exam_score(student_id,subject,score,exam_month)
	VALUES(1,'MATH',78,'2024-07'),
	(1,'SQL',70,'2024-8'),
	(1,'MATH',72,'2024-09'),
	(1,'SQL',88,'2024-09'),
	(1,'ENGLISH',65,'2024-10'),
	(2,'MATH',88,'2024-07'),
	(2,'SQL',92,'2024-8'),
	(2,'MATH',91,'2024-09'),
	(2,'SQL',95,'2024-09'),
	(2,'ENGLISH',78,'2024-10'),
	(3,'MATH',48,'2024-07'),
	(3,'SQL',55,'2024-8'),
	(3,'MATH',55,'2024-09'),
	(3,'SQL',60,'2024-09'),
	(3,'ENGLISH',68,'2024-10'),
	(4,'MATH',89,'2024-09'),
	(4,'SQL',85,'2024-09'),
	(4,'ENGLISH',78,'2024-10'),
	(5,'MATH',70,'2024-07'),
	(5,'SQL',67,'2024-8'),
	(5,'MATH',73,'2024-09'),
	(6,'SQL',90,'2024-09'),
	(6,'ENGLISH',85,'2024-10'),
	(6,'MATH',92,'2024-07'),
	(7,'SQL',78,'2024-8'),
	(7,'MATH',88,'2024-09'),
	(7,'SQL',84,'2024-09'),
	(8,'ENGLISH',68,'2024-10');	
CREATE TABLE projects(
project_id SERIAL PRIMARY KEY,
student_id INTEGER NOT NULL REFERENCES students(student_id),
title VARCHAR(80)NOT NULL,
marks INTEGER NOT NULL CHECK (marks BETWEEN 0 AND 100)
);
INSERT INTO projects(student_id,title,marks)
	VALUES(1,'todo app in react',78),
	(2,'e-commerece api',96),
	(3,'attendance tracker',72),
	(4,'portfolio website',88),
	(6,'blog cms',81),
	(7,'chat app with websockets',90);
SELECT*FROM projects;
SELECT*FROM exam_score;
SELECT*FROM students;
-- 1. get exam attemps that scores above averge
SELECT AVG(score)AS avg_score FROM exam_score;
SELECT s.name AS student_name,s.student_id AS student_id,
s.bracnch AS student_bracnch,
e.subject AS subject_name,
e.score AS st_exam_score
FROM students s
INNER JOIN
exam_score e
ON s.student_id=e.student_id
WHERE e.score>(SELECT AVG(score) AS avg_score FROM exam_score);
SELECT* FROM exam_score
WHERE score>(SELECT AVG(score) AS avg_score FROM exam_score); 
-- 2.criteria for placement at least 1 exam attempt have score>=90 AND 
-- any one of their projects should have marks>=85
SELECT student_id FROM exam_score WHERE score>=90
SELECT student_id FROM projects WHERE marks>=85
SELECT s.student_id,s.name FROM students s
WHERE s.student_id IN (SELECT student_id FROM exam_score WHERE score>=90)
AND 
s.student_id IN (SELECT student_id FROM projects WHERE marks>=85);
-- 3. we need to have total score has earned and number of exams attempted
--we also need to have student's name and bracnch in the result
SELECT s.name,s.bracnch,
total_stats.total_score,total_stats.total_attempts FROM (SELECT student_id,
SUM(score) AS total_score,
COUNT(*) AS total_attempts
FROM exam_score
GROUP BY student_id) AS total_stats
INNER JOIN students s
ON s.student_id=total_stats.student_id;
-- 4. for each project get student's name,bracnch,project marks,
-- and their average exam score on the same row
SELECT s.name,s.bracnch,p.title,p.marks,
exam_avg.avg_score
FROM projects AS P 
INNER JOIN students AS s ON  s.student_id=p.student_id
INNER JOIN(
SELECT student_id,
AVG(score) as avg_score
FROM exam_score
GROUP BY student_id
) AS exam_avg ON exam_avg.student_id=p.student_id;
-- 5.there is a need of a report where we have list of exam attemps
-- which are above average (score>average class score)
-- also include name of the student in the report
CREATE TABLE high_scores_report(
	id SERIAL PRIMARY KEY,
	student_id INTEGER NOT NULL,
	student_name VARCHAR(30) NOT NULL,
	subject VARCHAR(30) NOT NULL,
	score INTEGER NOT NULL,
	archived_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
	);
	INSERT INTO high_scores_report(
student_id,
student_name,
subject,
score
)
SELECT
s.student_id,
s.name,
e.subject,
e.score
FROM exam_score AS e
INNER JOIN students AS s ON s.student_id=e.student_id
WHERE e.score>(
	 SELECT AVG(score) FROM exam_score
)
SELECT*FROM high_scores_report;
-- 

WITH cls_avg AS(
  SELECT AVG(score) AS
class_avergae
  FROM exam_score
)
SELECT
s.name AS student_name,
s.branch AS student_branch,
e.score,
ca.class_average

FROM exam_score AS e

INNER JOIN students AS s_id
ON s.student_id = e.student_id

CROSS JOIN cls_avg AS ca

WHERE e.score<ca.class_average;

-- 
WITH exam_toppers AS(
  SELECT DISTINCT student_id
  FROM exam_score
  WHERE score>=90
),

project_toppers AS(
  SELECT DISTINCT student_id
  FROM projects
  WHERE score>=85
)

SELECT
s.student_id,
s.name,
s.branch

FROM students AS s

INNER JOIN exam_toppers AS et
ON et.student_id = s.student_id

INNER JOIN project_toppers AS pt
ON pt.student_id = s.student_id;



