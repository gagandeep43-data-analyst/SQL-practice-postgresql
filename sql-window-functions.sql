CREATE TABLE karamjeet(
p_id SERIAL PRIMARY KEY,
p_name VARCHAR(100)NOT NULL,
category VARCHAR(50),
price NUMERIC(10,2),
quantity INTEGER,
added_at TIMESTAMP,
discount_rate NUMERIC(5,2)
);
INSERT INTO karamjeet(p_name,category,price,quantity,added_at,discount_rate)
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
SELECT * FROM karamjeet; 	
SELECT
	p_id,
	p_name,
	category,
	price,
	ROW_NUMBER()OVER(
		PARTITION BY category
		ORDER BY price DESC
	) AS row_num
FROM karamjeet;

SELECT
	p_id,
	p_name,
	category,
	price,
	ROW_NUMBER()OVER(
		PARTITION BY category
		ORDER BY price DESC
	) AS ranking,
	DENSE_RANK() OVER(
		PARTITION BY category
		ORDER BY price DESC
	) AS ranking
FROM karamjeet;

SELECT
	p_id,
	p_name,
	category,
	price,
	ROW_NUMBER()OVER(
		PARTITION BY category
		ORDER BY price DESC
	) AS category_running_total
FROM karamjeet;

SELECT
	p_id,
	p_name,
	category,
	price,
	SUM (price) OVER(
		ORDER BY price DESC
	) AS running_total,
	AVG(price) OVER(
		PARTITION BY category
	) AS category_avg_price
FROM karamjeet;
