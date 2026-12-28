SELECT CURRENT_DATABASE();
CREATE TABLE sales_data (
    row_id INT PRIMARY KEY,
    order_id INT,
    order_date DATE,

    customer_id INT,
    customer_name VARCHAR(100),
    customer_email VARCHAR(100),
    customer_phone VARCHAR(20),
    customer_city VARCHAR(50),
    customer_state VARCHAR(50),
    customer_country VARCHAR(50),

    product_id INT,
    product_name VARCHAR(100),
    product_category VARCHAR(50),
    unit_price DECIMAL(10,2),

    supplier_id INT,
    supplier_name VARCHAR(100),
    supplier_country VARCHAR(50),

    employee_id INT,
    employee_name VARCHAR(100),
    employee_dept VARCHAR(50),

    quantity INT,
    discount_pct DECIMAL(5,2),
    total_amount DECIMAL(10,2),

    payment_method VARCHAR(30),
    order_status VARCHAR(20),
    shipping_date DATE
);
-- 1. Check total records
SELECT count(*)
FROM sales_data


-- 2. Check distinct countries
SELECT DISTINCT customer_country
FROM sales_data
ORDER BY customer_country;


-- 3. Check order date range
SELECT 
MIN(order_date) AS First_order,
MAX(order_date) AS Last_order
FROM sales_data;

-- 4. Check order status distribution
SELECT 
order_status,
count(*) AS total_orders
FROM sales_data
GROUP BY order_status 
ORDER BY total_orders DESC; 

-- 5. Check NULL values
SELECT
COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customers,
COUNT(*) FILTER (WHERE product_id IS NULL) AS missing_products,
COUNT(*) FILTER (WHERE shipping_date IS NULL) AS missing_shipping_dates
FROM sales_data;

-- Exercise 1: Find duplicate row IDs
SELECT 
row_id,
count(*) AS Duplicate_count
FROM sales_data
GROUP BY row_id 
HAVING count(*) > 1;

-- Exercise 2: Find orders containing multiple products
SELECT 
order_id,
count(*) AS total_items 
FROM sales_data
GROUP BY order_id 
HAVING count(*) > 1 
ORDER BY total_item DESC; 

-- Exercise 3: Find products generating the highest revenue
SELECT
    product_name,
    SUM(total_amount) AS total_revenue
FROM sales_data
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 10;

-- Exercise 4: Find invalid quantities
SELECT *
FROM sales_data
WHERE quantity <= 0;

-- Exercise 5: Monthly revenue
SELECT
DATE_TRUNC('month', order_date) AS sales_month,
SUM(total_amount) AS monthly_revenue
FROM sales_data
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY sales_month;

-- practise uuid (randomly creates id for the customers )
CREATE TABLE customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_name VARCHAR(100)
);
INSERT INTO customers (customer_name)
VALUES ('Himanshu');
 SELECT * FROM customers c 
 
-- arrey 
CREATE TABLE students(
student_id int,
student_name varchar(100),
skill TEXT[]
);

INSERT INTO students
VALUES
(1, 'ram',
ARRAY['python','mysql', 'c++'])


SELECT 
student_name,
skill[1]
FROM students s 

SELECT *
FROM students
WHERE 'mysql' = ANY(skill);

-- JSONB
CREATE TABLE employee_details (
    employee_id INT,
    details JSONB
);
INSERT INTO employee_details
VALUES (
    1,
    '{
        "name": "Himanshu",
        "city": "Kathmandu",
        "experience": 1
    }'
);

SELECT details
FROM employee_details;

-- Retrieve only the name:
SELECT details ->> 'name' AS employee_name
FROM employee_details;

/*Operator	Purpose
->	 Retrieve JSON value
->>	 Retrieve value as text
?	   Check whether a top-level key exists
@>	  Check whether JSON contains another JSON value*/

CREATE TABLE customers1 (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100)
);
INSERT INTO customers1 (customer_name)
VALUES ('Himanshu'),('ram')
;
TRUNCATE TABLE customers1 RESTART IDENTITY;
-- is useful when you want to clear a table and restart its auto-incrementing IDs during practice.
SELECT * FROM customers1


-- 











