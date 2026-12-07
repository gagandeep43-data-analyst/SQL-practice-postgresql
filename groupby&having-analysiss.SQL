CREATE TABLE smartphones(
brand_name VARCHAR(100),
model VARCHAR(225),
price INTEGER,
rating NUMERIC(3,1),
has_5g BOOLEAN,
has_nfc BOOLEAN,
has_ir_blaster BOOLEAN,
processor_brand VARCHAR(100),
num_cores NUMERIC(4,1),
processer_speed NUMERIC(5,2),
battary_capasity NUMERIC(8,2),
fast_charging_available INTEGER,
fast_charging NUMERIC(6,2),
ram_capacity NUMERIC(5,2),
internal_mamory NUMERIC(6,2),
sacreen_size NUMERIC(5,2),
refress_rate INTEGER,
num_rear_cameras INTEGER,
num_front_comeras NUMERIC(3,1),
os VARCHAR(100),
primary_cemras_rear
NUMERIC(6,2),
primary_cemeras_front
NUMERIC(6,2),
extended_momery_availible
INTEGER,
 extended_upto NUMERIC(6,2),
 resolution_width INTEGER,
 resolution_height INTEGER
 );
SELECT*FROM smartphones;

-- 1.group smartphones by brand name and get the count,average price, max rating,average screensize and average battery capacity.
SELECT
	brand_name,
	COUNT(*) AS num_phones,
	ROUND(AVG(price)) AS avg_price,
	MAX(rating) AS max_rating,
	ROUND(AVG(sacreen_size),2) AS avg_screen_size,
	ROUND(AVG(battary_capasity)) AS avg_battery_capacity
FROM smartphones
GROUP BY brand_name;
-- 2.group smartphones by whether they  have NFC and get the average price and rating.
SELECT
	has_nfc,
	AVG(price) AS avg_price,
	AVG(rating) AS avg_rating
FROM smartphones
GROUP BY has_nfc;
-- 3.group smartphones by extended memory availability and get the average price.
SELECT
	extended_momery_availible,
	AVG(price) AS avg_price
FROM smartphones
GROUP BY extended_momery_availible;
-- 4.group smartphones by brand name and processor brand and get the count of models and average primary camera resolution
SELECT
	brand_name,
	processor_brand,
	COUNT(*) AS num_phones,
	ROUND(AVG(primary_cemras_rear)) AS avg_camera_resolution
FROM smartphones
GROUP BY brand_name,processor_brand;
-- 5.find the top most costly phone brands.
SELECT
	brand_name,
	ROUND(AVG(price)) AS avg_price
FROM smartphones
GROUP BY brand_name 
ORDER BY avg_price DESC
LIMIT 5;
-- 6.which brand makes the smallest screen smartphones.
SELECT
	brand_name,
	ROUND(AVG(sacreen_size),2) AS avg_screen_size,
FROM smartphones
GROUP BY brand_name
ORDER BY avg_screen_size ASC
LIMIT 1;
-- 7.find the average price of 5g phones vs average price of non 5g phones
SELECT
	has_5g,
	ROUND(AVG(price),2) AS avg_price
FROM smartphones
GROUP BY has_5g;
-- 8.group smartphones by brand and find the brand with the highest number of models that have both NFC and an IR blaster.
SELECT
	brand_name,
	COUNT(*) AS phone_count
FROM smartphones
WHERE has_nfc='True'
	AND has_ir_blaster='Ture'
GROUP BY brand_name
ORDER BY phone_count DESC
LIMIT 1;
-- 9.find all samsung 5g -enabled smartphones and find the average price for NFC and non-NFC.
FROM smartphones
WHERE brand_name='samsung'
	AND has_5g='True'

SELECT
	has_nfc,
	ROUND(AVG(price),2) AS avg_price
FROM smartphones
WHERE brand_name='samsung'
	AND has_5g='True'
GROUP BY has_nfc;
-- 10.find the phone name and price of the costiest phone
SELECT
	model,
	price
FROM smartphones
ORDER BY price DESC
LIMIT 1;

-- 11.find the average rating of smartphone brands which have more than 20 phones
SELECT
	brand_name,
	COUNT(*) AS num_phones,
	AVG(rating) AS avg_rating
FROM smartphones
GROUP BY brand_name
HAVING COUNT(*)>20;
-- 12.find the top 3 brands with the highest average RAM that have a refresh rate of at least 90 Hz and 
-- fast charging available.Do not considers brands which have less than 10 phones.
SELECT
	brand_name,
	AVG(ram_capacity) AS avg_ram
FROM smartphones
WHERE refress_rate >=90
	AND fast_charging_available=1
GROUP BY brand_name
HAVING COUNT(*) >=10
ORDER BY avg_ram DESC
LIMIT 3;
-- 13.find the average price of phone brands with average rating greater than 70 and more than 10 phones among all 5g enabled phones.
SELECT
	brand_name,
	COUNT(*) AS num_phones,
	AVG(rating) AS avg_rating,
	ROUND(AVG(price),2) AS avg_price
FROM smartphones
WHERE has_5g='True'
GROUP BY brand_name
HAVING AVG(rating)>70
	AND COUNT(*)>10;