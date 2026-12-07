CREATE TABLE product(
product_id SERIAL PRIMARY KEY,
product_name VARCHAR NOT NULL,
price NUMERIC(10,2) CHECK(price>=1),
stock INTEGER DEFAULT 0 CHECK(stock>=0),
sku VARCHAR UNIQUE
);
SELECT*FROM product
INSERT INTO product(product_name,price,stock,sku)
	VALUES('loshain',100.00,21,'gdgg'),
	('cream',200.00,33,'hdhvh'),
	('consiler',300.00,50,'ggfeh'),
	('moishuriser',500.00,80,'gfdjgsu')
INSERT INTO product(product_name,price,sku)
	VALUES('loshayin',1080.00,'gdggh')
INSERT INTO product(product_name,price,stock,sku)
	VALUES('loshayyin',10809.00,-45,'gdgigh')

DROP TABLE product;