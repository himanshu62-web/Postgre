-- 1nf 
CREATE TABLE sale_data_1nf(
    row_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    order_date DATE,
    customer_id INTEGER,
    customer_name VARCHAR(100),
    customer_email VARCHAR(100),
    customer_phone VARCHAR(20),
    customer_city VARCHAR(50),
    customer_state VARCHAR(50),
    customer_country VARCHAR(150),
    product_id INTEGER,
    product_name VARCHAR(100),
    product_category VARCHAR(50),
    unit_price DECIMAL(10,2),
    supplier_id INTEGER,
    supplier_name VARCHAR(100),
    supplier_country VARCHAR(50),
    employee_id INTEGER,
    employee_name VARCHAR(100),
    employee_dept VARCHAR(50),
    quantity INTEGER,
    discount_pct DECIMAL(5,2),
    total_amount DECIMAL(10,2),
    payment_method VARCHAR(30),
    order_status VARCHAR(20),
    shipping_date DATE
);
INSERT INTO sales_data_1nf
SELECT *
FROM sales_data;

SELECT COUNT(*) 
FROM sales_data_1nf;


SELECT *
FROM sales_data_1nf
LIMIT 10;

CREATE TABLE products_2nf (
product_id INTEGER PRIMARY KEY,
product_name VARCHAR(100),
product_category VARCHAR(50),
unit_price DECIMAL(10,2),
supplier_id INTEGER,
supplier_name VARCHAR(100),
supplier_country VARCHAR(50)
);
INSERT INTO products_2nf
SELECT DISTINCT
product_id,
product_name,
product_category,
unit_price,
supplier_id,
supplier_name,
supplier_country
FROM sales_data_1nf;

SELECT *
FROM products_2nf;

SELECT COUNT(*)
FROM products_2nf;

CREATE TABLE order_2nf (
    order_id INTEGER PRIMARY KEY,
    order_date DATE,
    customer_id INTEGER,
    customer_name VARCHAR(100),
    customer_email VARCHAR(100),
    customer_phone VARCHAR(20),
    customer_city VARCHAR(50),
    customer_state VARCHAR(50),
    customer_country VARCHAR(150),
    payment_method VARCHAR(30),
    order_status VARCHAR(20)
);
INSERT INTO order_2nf
SELECT DISTINCT
    order_id,
    order_date,
    customer_id,
    customer_name,
    customer_email,
    customer_phone,
    customer_city,
    customer_state,
    customer_country,
    payment_method,
    order_status
FROM sales_data_1nf;

SELECT *
FROM order_2nf;
SELECT COUNT(*)
FROM order_2nf;


CREATE TABLE order_item_2nf (
row_id INTEGER PRIMARY KEY,
order_id INTEGER,
product_id INTEGER,
quantity INTEGER,
discount_pct DECIMAL(5,2),
total_amount DECIMAL(10,2),
shipping_date DATE,

 FOREIGN KEY (order_id)
 REFERENCES order_2nf(order_id),

 FOREIGN KEY (product_id)
 REFERENCES products_2nf(product_id)
);
INSERT INTO order_item_2nf
SELECT DISTINCT
row_id,
order_id,
product_id,
quantity,
discount_pct,
total_amount,
shipping_date
FROM sales_data_1nf;

SELECT *
FROM order_item_2nf;

SELECT COUNT(*)
FROM order_item_2nf;

-- 3nf 
CREATE TABLE customer_3nf (
customer_id INTEGER PRIMARY KEY,
customer_name VARCHAR(100),
customer_email VARCHAR(100),
customer_phone VARCHAR(20),
customer_city VARCHAR(50),
customer_state VARCHAR(50),
customer_country VARCHAR(150)
);
INSERT INTO customer_3nf
SELECT DISTINCT
customer_id,
customer_name,
customer_email,
customer_phone,
customer_city,
customer_state,
customer_country
FROM sales_data_1nf;

CREATE TABLE supplier_3nf (
supplier_id INTEGER PRIMARY KEY,
supplier_name VARCHAR(100),
 supplier_country VARCHAR(50)
);

INSERT INTO supplier_3nf
SELECT DISTINCT
supplier_id,
supplier_name,
supplier_country
FROM sales_data_1nf;

SELECT * FROM supplier_3nf;

SELECT COUNT(*) FROM supplier_3nf;

CREATE TABLE employee_3nf (
employee_id INTEGER PRIMARY KEY,
employee_name VARCHAR(100),
employee_dept VARCHAR(100)
);
INSERT INTO employee_3nf
SELECT DISTINCT
employee_id,
employee_name,
employee_dept
FROM sales_data_1nf;


SELECT * FROM employee_3nf;

SELECT COUNT(*) FROM employee_3nf;

CREATE TABLE product_3nf (
product_id INTEGER PRIMARY KEY,
product_name VARCHAR(100),
product_category VARCHAR(50),
supplier_id INTEGER,

FOREIGN KEY (supplier_id)
REFERENCES supplier_3nf(supplier_id)
);
INSERT INTO product_3nf
SELECT DISTINCT
product_id,
product_name,
product_category,
supplier_id
FROM sales_data_1nf;

SELECT * FROM product_3nf;

SELECT COUNT(*) FROM product_3nf;

DROP TABLE order_3nf;

CREATE TABLE order_3nf (
order_id INTEGER PRIMARY KEY,
order_date DATE,
customer_id INTEGER,
employee_id INTEGER,
payment_method VARCHAR(30),
 order_status VARCHAR(50),

FOREIGN KEY (customer_id)
REFERENCES customer_3nf(customer_id),

FOREIGN KEY (employee_id)
REFERENCES employee_3nf(employee_id)
);


INSERT INTO order_3nf
SELECT DISTINCT
order_id,
order_date,
customer_id,
employee_id,
payment_method,
order_status
FROM sales_data_1nf;

SELECT COUNT(*)
FROM order_3nf;

CREATE TABLE order_item_3nf (
row_id INTEGER PRIMARY KEY,
order_id INTEGER,
product_id INTEGER,
unit_price DECIMAL(10,2),
quantity INTEGER,
discount_pct DECIMAL(5,2),
total_amount DECIMAL(10,2),
shipping_date DATE,

FOREIGN KEY (order_id)
REFERENCES order_3nf(order_id),

FOREIGN KEY (product_id)
REFERENCES product_3nf(product_id)
);

INSERT INTO order_item_3nf
SELECT DISTINCT
row_id,
order_id,
product_id,
unit_price,
quantity,
discount_pct,
total_amount,
 shipping_date
FROM sales_data_1nf;

SELECT *
FROM order_item_3nf;

SELECT COUNT(*) AS total_order_items
FROM order_item_3nf;


-- Access all 6 normalized tables
SELECT * FROM customer_3nf;

SELECT * FROM supplier_3nf;

SELECT * FROM employee_3nf;

SELECT * FROM product_3nf;

SELECT * FROM order_3nf;

SELECT * FROM order_item_3nf;


