CREATE TABLE roop(
product_id SERIAL PRIMARY KEY,
product_name VARCHAR(100),
category VARCHAR(50),
price NUMERIC(10,2),
quanitity INTEGER,
added_date DATE,
discount_rate NUMERIC(5,2)
);
SELECT* FROM roop;
INSERT INTO roop(product_name ,category,price,quanitity,added_date,discount_rate)
VALUES
('laptop','elcetronics',75000.50,10,'2024-01-15',10.00),
('smartphone','elcetronics',45000.99,25,'2024-02-28',5.00),
('headphone','accessories',1500.75,50,'2024-03-12',20.00),
('office chair','funiture',5500.00,20,'2024-04-24',12.00),
('desk','funiture',8800.00,15,'2023-01-23',19.00),
('moniter','elcetronics',12000.00,30,'2023-03-21',25.00),
('printer','elcetronics',9500.50,5,'2024-04-05',22.00),
('mouse','accessories',750.00,40,'2024-03-18',12.00),
('keyboard','accessories',1250.00,35,'2024-05-09',16.00),
('tablet','elcetronics',30000.00,12,'2024-04-19',5.00);
SELECT* FROM roop
SELECT SUM(quanitity) FROM roop;
SELECT SUM(price) FROM roop;
SELECT AVG(price) FROM roop;
SELECT AVG(quanitity) FROM roop
WHERE category ='elcetronics';
SELECT SUM(quanitity) FROM roop;
SELECT COUNT(product_id) FROM roop;
SELECT COUNT(*) FROM roop
WHERE category='accessories';
SELECT MAX(price) FROM roop;
SELECT SUM(quanitity) FROM roop;
SELECT MIN(price) FROM roop;
SELECT MIN(discount_rate) FROM roop;
SELECT UPPER(product_name) FROM roop;
SELECT UPPER(category) FROM roop;
SELECT LOWER(product_name) FROM roop;
SELECT LOWER(category) FROM roop;
SELECT CONCAT(product_name,' ',category) FROM roop;
SELECT CONCAT(product_name,',',price )FROM roop;
SELECT * FROM roop;
SELECT SUBSTRING(product_name,1,5) FROM roop;
SELECT SUBSTRING(category,1,3) FROM roop;
SELECT LENGTH(product_name) FROM roop;
SELECT LENGTH(product_name) FROM roop
SELECT LENGTH(TRIM('   moniter   ')) FROM roop; 
SELECT LENGTH(TRIM('   leptop   ')) FROM roop; 
SELECT REPLACE(product_name,'phone','device') FROM  roop
WHERE product_name='smartphone';
SELECT REPLACE(category,'elcetronics','elcetronics items') FROM  roop;
SELECT RIGHT(product_name,3) FROM roop;
SELECT RIGHT(category,5) FROM roop;


