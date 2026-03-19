IF OBJECT_ID('dim_customer','U') IS NOT NULL
	DROP TABLE dim_customer
CREATE TABLE dim_customer(
	customer_key INT,
	customer_id INT,
	CONSTRAINT pk_customer PRIMARY KEY (customer_key),
	full_name VARCHAR(50),
	email VARCHAR(50),
	city VARCHAR(50),
	name VARCHAR(50),
	state VARCHAR(50),
	registration_date DATE,
	customer_tenure_days INT,
	is_active BIT DEFAULT 1
)
IF OBJECT_ID('dim_product','U') IS NOT NULL
	DROP TABLE dim_product
CREATE TABLE dim_product(
	product_key INT,
	product_id INT,
	CONSTRAINT pk_product PRIMARY KEY (product_key),
	product_name VARCHAR(50),
	category VARCHAR(50),
	sub_category VARCHAR(50),
	brand VARCHAR(50),
	unit_price VARCHAR(50)
)
IF OBJECT_ID('dim_date','U') IS NOT NULL
	DROP TABLE dim_date
CREATE TABLE dim_date(
	date_key INT,
	full_date DATE,
	CONSTRAINT pk_key PRIMARY KEY (date_key),
	day_of_week DATE,
	day_of_month DATE,
	month DATE,
	month_name VARCHAR(50),
	year VARCHAR(50),
	quarter VARCHAR(50),
	is_weekend BIT DEFAULT 0
)
IF OBJECT_ID('dim_channel','U') IS NOT NULL
	DROP TABLE dim_channel
CREATE TABLE dim_channel(
	channel_key INT,
	channel_name VARCHAR(50),
	channel_group  VARCHAR(50),
	CONSTRAINT pk_channel PRIMARY KEY (channel_key)
)
IF OBJECT_ID('fact_sales','U') IS NOT NULL
	DROP TABLE fact_sales
CREATE TABLE fact_sales (
	sales_key INT,
	CONSTRAINT pk_sales PRIMARY KEY (sales_key),
	order_id INT, 
	customer_key INT, 
	FOREIGN KEY (customer_key) REFERENCES dim_customer(customer_key),
	product_key INT,
	FOREIGN KEY (product_key) REFERENCES dim_product(product_key),
	date_key INT,
	FOREIGN KEY (date_key) REFERENCES dim_date(date_key),
	channel_key INT,
	FOREIGN KEY (channel_key) REFERENCES dim_channel(channel_key),
	quantity INT,
	unit_price FLOAT, 
	discount_amout FLOAT,
	total_amout FLOAT,
	order_status VARCHAR(50)
)
