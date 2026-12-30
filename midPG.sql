/*A. QUERYING DATA
 SELECT
Purpose: Retrieve specific columns or all columns from a table.*/
-- Retrieve all columns and records
SELECT *
FROM sales_data;

-- Retrieve only customer name and email
SELECT
customer_name,
customer_email
FROM sales_data;

--CONCATENATION (||)
SELECT 
customer_name,
customer_id,
customer_name || '-' || customer_id AS customer_unique_id
FROM sales_data;
-- now()
SELECT NOW() AS current_datetime;

-- Column Aliases
SELECT
    customer_name AS customer,
    customer_email AS email,
    total_amount AS order_amount
FROM sales_data;
-- order by
-- Highest order amount first
SELECT
    customer_name,
    product_name,
    total_amount
FROM sales_data
ORDER BY total_amount DESC;
-- Lowest order amount first
SELECT
    customer_name,
    product_name,
    total_amount
FROM sales_data
ORDER BY total_amount ASC;

-- DISTINCT
-- Find unique customer names
SELECT DISTINCT
    customer_name
FROM sales_data;
-- DISTINCT ON
-- Find the highest order amount for each customer
SELECT DISTINCT ON (customer_name)
customer_name,
customer_country,
total_amount
FROM sales_data
ORDER BY customer_name, total_amount DESC;

-- B. FILTERING DATA
-- Retrieve customers from Iraq

SELECT
customer_name,
customer_country,
customer_city
FROM sales_data
WHERE customer_country = 'Iraq';

-- Comparison Operators

-- Greater than
SELECT customer_name, total_amount
FROM sales_data
WHERE total_amount > 2000;

-- Less than
SELECT customer_name, total_amount
FROM sales_data
WHERE total_amount < 2000;

-- Greater than or equal to
SELECT customer_name, total_amount
FROM sales_data
WHERE total_amount >= 1000;

-- Less than or equal to
SELECT customer_name, total_amount
FROM sales_data
WHERE total_amount <= 1000;

-- Not equal to
SELECT customer_name, total_amount
FROM sales_data
WHERE total_amount <> 1000;

-- Retrieve customers whose IDs are 1, 10 or 15

SELECT
customer_id,
customer_name,
customer_country
FROM sales_data
WHERE customer_id IN (1, 10, 15);

-- GROUP DATA
-- Count the number of orders for each customer

SELECT
    customer_id,
    customer_name,
    COUNT(*) AS total_orders
FROM sales_data
GROUP BY customer_id, customer_name;

-- Calculate total, average, highest and lowest order amount per country
SELECT
customer_country,
COUNT(*) AS total_orders,
SUM(total_amount) AS total_revenue,
ROUND(AVG(total_amount), 2) AS average_order,
MAX(total_amount) AS highest_order,
MIN(total_amount) AS lowest_order
FROM sales_data
GROUP BY customer_country
ORDER BY total_revenue DESC;
--HAVING
-- Find customers whose total spending is greater than 5000
SELECT
customer_id,
customer_name,
SUM(total_amount) AS total_spending
FROM sales_data
GROUP BY customer_id, customer_name
HAVING SUM(total_amount) > 5000; -- filters groups after grouping.


-- GROUPING SETS
-- Calculate revenue by country,
-- by product category,
-- and by country + product category
SELECT 
customer_country,
product_category,
sum(total_amount) AS total_revenue
FROM sales_data
GROUP BY GROUPING SETs ( -- combines multiple independent GROUP BY calculations into one query.
(customer_country),
(product_category),
(customer_country,product_category) -- Rows having the same country AND category are placed in the same group.
)
ORDER BY customer_country,product_category;

-- CUBE
SELECT
customer_country,
product_category,
SUM(total_amount) AS total_revenue
FROM sales_data
GROUP BY CUBE(
customer_country, product_category);


-- ROLLUP
SELECT 
customer_country,
product_category,
SUM(total_amount) AS total_revenue 
FROM sales_data
GROUP BY ROLLUP(
customer_country,
product_category
)
ORDER BY customer_country,product_category;
-- fetch 

SELECT 
customer_city, customer_name,customer_name,customer_id
FROM sales_data
FETCH FIRST ROW ONLY;
-- FIRST 10 ROWS 
SELECT 
customer_city, customer_name,customer_name,customer_id
FROM sales_data
FETCH NEXT 10 ROWs ONLY;


-- UNION 
-- UNION removes duplicate records

SELECT
customer_name,
customer_country
FROM sales_data
WHERE customer_country = 'Pakistan'
UNION
SELECT
customer_name,
customer_country
FROM sales_data
WHERE customer_country = 'Egypt';
 -- UNION ALL
-- UNION ALL keeps duplicate records 
SELECT
customer_name,
customer_country
FROM sales_data
WHERE customer_country = 'Pakistan'
UNION ALL
SELECT
customer_name,
customer_country
FROM sales_data
WHERE customer_country = 'Egypt';

-- INTERSECT
-- Find customer names that have orders
-- in both pakistan and egypt 

SELECT customer_name
FROM sales_data
WHERE customer_country = 'Pakistan'
INTERSECT
SELECT customer_name
FROM sales_data
WHERE customer_country = 'Egypt';

--EXCEPT
-- Find customers who have orders in pakistan
-- but do not have orders in egypt 
SELECT 
customer_id,
customer_name
FROM sales_data
WHERE customer_country = 'Pakistan'
EXCEPT	-- Return distinct records from the first query that do not exist in the second query.
SELECT 
customer_id, customer_name 
FROM sales_data
WHERE customer_country = 'Egypt';

-- cte
-- Retrieve customers whose names start with A

WITH customer_cte AS (
SELECT 
customer_id,
customer_name,
customer_phone,
customer_city 
FROM sales_data
WHERE customer_name ILIKE 'A%'
)
SELECT * FROM customer_cte 

-- cte with group by 
-- Find customers whose total revenue exceeds 5000
WITH customer_revenue AS (
SELECT
customer_id,
customer_name,
SUM(total_amount) AS total_revenue
FROM sales_data 
GROUP BY customer_id, customer_name)
SELECT *
FROM customer_revenue
WHERE total_revenue > 5000;

-- RECURSIVE CTE
--  A Recursive CTE is a CTE that repeatedly refers to its own result to perform a calculation or retrieve hierarchical data.
 -- 2.Recursive CTE
WITH RECURSIVE recursive_cte as (
SELECT sd.customer_name,sd.customer_phone,sd.customer_city
 FROM sales_data sd
UNION 
 SELECT sd.customer_name,sd.customer_phone,rc.customer_city
 FROM sales_data sd
 JOIN recursive_cte rc
ON sd.customer_name= rc.customer_name
 )
 select * from recursive_cte;
 
-- ARRAY
-- using any 
SELECT * FROM sales_data
WHERE order_status ILIKE any(
ARRAY ['Cancelled','Pending']);


-- using all 
SELECT * FROM sales_data
WHERE order_status ILIKE ALL(
ARRAY ['Cancelled']);

-- Retrieve orders paid through Cash or Card
SELECT
customer_name,
payment_method,
total_amount
FROM sales_data
WHERE payment_method ILIKE ANY(
ARRAY['Cash', 'Card']
);
 
-- 1. Create table with JSONB
CREATE TABLE json_products(
id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
name varchar(255) NOT NULL,
properties JSONB
);

-- 2. Insert JSONB data
INSERT INTO json_products (name, properties)
VALUES
(
    'Nike T-shirt',
    '{"color": "white", "size": ["S", "M", "L", "XL"]}'
),
(
    'Adidas Shoes',
    '{"color": "black", "size": ["40", "41", "42"], "price": 5000}'
)
RETURNING *;
 
-- Extract product color using ->.
SELECT  
name, properties ->'color' AS color -- returns the json value 
FROM json_products

--Extract product color using ->>.
SELECT  
name, properties ->>'color' AS color -- returns as text
FROM json_products

SELECT
    properties -> 'color' AS json_color,
    properties ->> 'color' AS text_color
FROM json_products;

-- Find products with white color
SELECT *
FROM json_products
WHERE properties ->> 'color' = 'white';

-- HSTORE
--HSTORE stores both keys and values as text. It also does not support nested objects or arrays.
-- 1. Enable HSTORE extension
CREATE EXTENSION IF NOT EXISTS hstore;
-- 2. Create books table
CREATE TABLE books (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(255),
    attr HSTORE -- Stores multiple key-value pairs using HSTORE
);
-- 3. Insert records

INSERT INTO books (title, attr)
VALUES
(
    'PostgreSQL Guide',
    '"author" => "John",
     "publisher" => "OReilly",
     "weight" => "500",
     "ISBN-13" => "978-1449370001"'
),
(
    'SQL Fundamentals',
    '"author" => "David",
     "publisher" => "TechPress",
     "weight" => "350",
     "ISBN-13" => "978-1234567890"'
)
RETURNING *;

SELECT attr
FROM books;

-- Extract a specific value using ->.
SELECT
    title,
    attr -> 'author' AS author
FROM books;
-- Extract multiple attributes.
SELECT
    title,
    attr -> 'author' AS author,
    attr -> 'publisher' AS publisher,
    attr -> 'weight' AS weight
FROM books;

SELECT *
FROM books
WHERE attr ? 'author'; -- the ? operator to check whether a key exists.





