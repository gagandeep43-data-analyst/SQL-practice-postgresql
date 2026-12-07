CREATE TABLE gogi(
p_id SERIAL PRIMARY KEY,
p_name VARCHAR(100)NOT NULL,
category VARCHAR(50),
price NUMERIC(10,2),
quantity INTEGER,
added_at TIMESTAMP,
discount_rate NUMERIC(5,2)
);
DROP TABLE gogi;
SELECT * FROM gogi;
INSERT INTO gogi(p_name,category,price,quantity,added_at,discount_rate)
	VALUES('laptop','electronics',55000.00,15,'2024-01-10 09:30:00',10.00),
	('smartphone','electronics',45000.00,30,'2024-02-12 14:45:00',15.00),
	('office chair','furniture',7500.00,12,'2024-03-18 11:20:00',8.00),
	('study table','furniture',7500.00,12,'2024-04-05 10:05:00',5.00),
	('headphones','electronics',1500.00,50,'2024-05-22 16:10:00',12.00),
	('water bottle','accessories',500.00,40,'2024-06-21 08:15:00',5.00),
	('keyboard','electronics',1200.00,40,'2024-07-15 13:08:00',10.00),
	('running sheos','footware',3000.00,25,'2024-08-29 18:25:00',20.00),
	('backpack','accessories',1000.00,35,'2024-09-03 12:00:00',15.00),
	('wrist watch','accessories',5000.00,20,'2024-10-25 20:40:00',25.00);
-- 1.
SELECT NOW();
-- 2.
SELECT NOW()AS current_datetime;
-- 3.
SELECT CURRENT_DATE AS today_date;
-- 4.
SELECT p_name,CURRENT_DATE AS today_date
FROM gogi;
-- 5.
SELECT CURRENT_TIME AS current_time;
-- 6.
SELECT CURRENT_TIME AS current_time;
-- 7.
SELECT p_name,
		CURRENT_DATE - added_at::date AS days_since_added
FROM gogi;
-- 8.
SELECT p_name, added_at
FROM gogi
WHERE added_at< NOW()-INTERVAL '180 days';
-- 9.
SELECT p_name,
		EXTRACT(YEAR FROM added_at) AS added_year
FROM gogi;
-- 10.
SELECT p_name,
		EXTRACT(MONTH FROM added_at) AS added_month,
		EXTRACT(DAY FROM added_at)AS added_day
FROM gogi;
-- 11.
SELECT p_name,added_at,
		AGE(NOW(), added_at) AS time_since_added
FROM gogi
ORDER BY added_at ASC;
-- 12.
SELECT p_name,added_at,
		AGE(NOW(), added_at) AS time_since_added
FROM gogi
ORDER BY added_at DESC
LIMIT 1;
-- 13.
SELECT p_name,
		TO_CHAR(added_at, 'Day ,Month YYYY') AS formatted_date
FROM gogi;
-- 14.
SELECT p_name,
		TO_CHAR(added_at, 'Day,DD-MM-YYYY') AS formatted_date
FROM gogi;
-- 15.
SELECT p_name,
		DATE_PART('dow',added_at)AS day_of_week
FROM gogi;
-- 16.
SELECT p_name,
		DATE_PART('year', added_at)AS added_year,
        DATE_PART('month', added_at)AS added_month
FROM gogi;
-- 17.
SELECT p_name,
		DATE_PART('day',added_at)AS day_of_month
FROM gogi;
-- 18.
SELECT p_name,
		DATE_PART('quarter', added_at)AS added_quarter,
        DATE_PART('week', added_at)AS added_week
FROM gogi;
-- 19.
SELECT p_name,
		DATE_PART('hour',added_at)AS added_hour
FROM gogi;
-- 20.
SELECT p_name,
		DATE_PART('doy',added_at)AS day_of_year
FROM gogi;
-- 21.
SELECT p_name,
		DATE_TRUNC('year',added_at)AS month_start
FROM gogi;
-- 22.
SELECT p_name,
		DATE_TRUNC('month',added_at)AS month_start
FROM gogi
WHERE EXTRACT(YEAR FROM added_at)=2024;
-- 23.
SELECT p_name,added_at,
		added_at+INTERVAL '6 months' AS date_after_6_months
FROM gogi;
-- 24.
SELECT p_name,
		added_at+INTERVAL '30 days' AS date_after_30_days
FROM gogi;
-- 25.
SELECT TO_DATE('21-02-2025','DDD-MMM-YYYY') AS converted_date;
-- 26.
SELECT TO_DATE('15/08/2024','DD-MM-YYYY')AS converted_date;
-- 27.
SELECT p_name,added_at,
		EXTRACT(YEAR FROM added_at) AS added_year
FROM gogi;
-- 28.
SELECT p_name,
		TO_CHAR(added_at, 'Month') AS month_name
FROM gogi;
-- 29.
SELECT p_name,added_at
FROM gogi
WHERE added_at>=TIMESTAMP '2024-01-01 00:00:00'
 AND added_at < TIMESTAMP '2024-04-01 00:00:00';
-- 30.
SELECT p_name,added_at
FROM gogi
WHERE added_at::time BETWEEN TIME '09:00:00' AND TIME '17:00:00';
-- 31.
SELECT p_name,
		CURRENT_DATE - added_at::date AS days_since_added
FROM gogi
ORDER BY added_at ASC;
-- 32.
SELECT p_name,
		TO_CHAR(added_at, 'YYYY-MM') AS  year_month
FROM gogi;
-- 33.
SELECT p_name,
		DATE_TRUNC('DAY',added_at)AS day_start
FROM gogi;
-- 34.
SELECT p_name,added_at
FROM gogi
WHERE DATE_PART('dow',added_at)=0;


