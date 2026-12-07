CREATE TABLE harman(
p_id SERIAL PRIMARY KEY,
p_name VARCHAR(100)NOT NULL,
category VARCHAR(50),
price NUMERIC(10,2),
quantity INTEGER,
added_at TIMESTAMP,
discount_rate NUMERIC(5,2)
);
INSERT INTO harman(p_name,category,price,quantity,added_at,discount_rate)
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
SELECT * FROM harman; 	
SELECT p_name,quantity,
	CASE 
	WHEN quantity<=15 THEN 'out of stock soon'
	WHEN quantity>15 AND quantity<=35 THEN 'in stock'
	ELSE 'large-stock'
	END AS stockdetail
FROM harman;
SELECT * FROM harman;
SELECT p_name,price,quantity,
	CASE
	WHEN price>7000 AND quantity>30 THEN 'high value & goods stock'
	ELSE 'regular item'
	END AS product_status
FROM harman;
SELECT p_name,category,price,
	CASE
	WHEN category='electronics' AND price>7000 THEN 'premium electronics'
	ELSE 'regular item'
	END AS product_status
FROM harman;
SELECT p_name,category,
	CASE
	WHEN category='electronics'OR category='furniture'THEN 'main category'
	ELSE 'other category'
	END AS category_status
FROM harman;
SELECT p_name,price,quantity,
	CASE
	WHEN quantity<30 OR price>7000 THEN 'check product'
	ELSE 'normal product'
	END AS stock_status
FROM harman;
SELECT p_name,category,
	CASE
	WHEN category IN('electronics','furniture')THEN 'selected category'
	ELSE 'other category'
	END AS product_group
FROM harman;
SELECT p_name,quantity,
	CASE 
	WHEN quantity IN(10,20,30)THEN 'TARGET STOCK'
	ELSE 'normal stock'
	END AS stock_status
FROM harman;
SELECT p_name,category,
	CASE
	WHEN category NOT IN('electronics','furniture')THEN 'OTHER PRODUCT'
	ELSE 'main product'
	END AS product_check
FROM harman;
SELECT p_name,price,
	CASE
	WHEN price NOT IN(500,1200,1500)THEN 'DIFFERNET PRICE'
	ELSE 'noraml price'
	END AS price_status
FROM harman;
SELECT p_name,price,
	CASE
	WHEN price BETWEEN 1000 AND 7000 THEN 'AFFORADABLE'
	ELSE 'other price range'
	END AS price_category
FROM harman;
SELECT p_name,quantity,
	CASE
	WHEN quantity BETWEEN 10 AND 30 THEN 'AVAILABLE STOCK'
	ELSE 'limited stock'
	END AS stock_status
FROM harman;
SELECT p_name,category,quantity,
	CASE
	WHEN quantity>=30 AND category IN('electronics','furniture') THEN 'available sleceted item'
	ELSE 'normal product'
	END AS stock_status
FROM harman;
SELECT p_name,price,quantity,
	CASE
	WHEN quantity>30 OR price BETWEEN 1000 AND 3000 THEN 'SPECIAL ITEM'
	ELSE 'normal item'
	END AS stock_status
FROM harman;
SELECT p_name,category,
	CASE
	WHEN category LIKE 'electronics%' THEN 'ELECTRONIC ITEM'
	WHEN category LIKE 'furniture%' THEN 'FURNITURE ITEM'
	ELSE 'other item'
	END AS category_check
FROM harman;
SELECT p_name,
	CASE
	WHEN p_name LIKE'w%' THEN 'start with w'
	WHEN p_name LIKE'%e' THEN 'ends with e'
	ELSE 'other name'
	END AS name_check
FROM harman;
SELECT *FROM harman;
ALTER TABLE harman
ADD COLUMN discount_price INTEGER;
UPDATE harman
SET discount_price=price*0.10
WHERE p_name NOT IN('laptop','smartphone');
SELECT p_name,discount_price,
	COALESCE(discount_price,price) AS final_price
FROM harman;

















	