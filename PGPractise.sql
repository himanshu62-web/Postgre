CREATE SCHEMA learning;
SET search_path TO learning;


SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'learning';


CREATE TABLE departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

INSERT INTO departments (department_name, location)
VALUES
('IT', 'Kathmandu'),
('Marketing', 'Pokhara'),
('Finance', 'Kathmandu'),
('HR', 'Lalitpur'),
('Sales', 'Bhaktapur');

CREATE TABLE employees (
    employee_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(10,2),
    gender VARCHAR(10),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE
);
INSERT INTO employees
(first_name, last_name, email, salary, gender, department_id, hire_date)
VALUES
('Aarav', 'Sharma', 'aarav@gmail.com', 65000, 'M', 1, '2022-01-15'),
('Bina', 'Thapa', 'bina@gmail.com', 55000, 'F', 2, '2021-05-10'),
('Rohan', 'Karki', 'rohan@gmail.com', 75000, 'M', 1, '2020-03-20'),
('Sita', 'Rai', 'sita@gmail.com', 48000, 'F', 3, '2023-02-01'),
('Nisha', 'Gurung', 'nisha@gmail.com', 60000, 'F', 5, '2022-08-12'),
('Amit', 'KC', 'amit@gmail.com', 45000, 'M', 4, '2024-01-05'),
('Kabir', 'Shah', 'kabir@gmail.com', 70000, 'M', 5, '2021-09-18');
-- inserting multiple employees 
INSERT INTO learning.employees
(first_name, last_name, email, salary, gender, department_id, hire_date)
VALUES
('Priya', 'KC', 'priya@gmail.com', 58000, 'F', 2, '2025-02-10'),
('Nabin', 'Rai', 'nabin@gmail.com', 62000, 'M', 3, '2025-03-15');
 
-- update one employee salaary 
UPDATE learning.employees 
SET salary= 70000
WHERE employee_id= 1; 

-- Increase everyone salary by 5k
UPDATE learning.employees 
SET salary = salary + 5000;

-- Update multiple columns
UPDATE learning.employees e 
SET salary = 75000,
department_id=2
WHERE employee_id =3;

-- Update with RETURNING
UPDATE learning.employees e 
SET salary = salary + 3000
WHERE department_id=1
RETURNING employee_id,first_name,salary;


-- Delete one employee
DELETE FROM learning.employees 
WHERE employee_id = 4;

-- Delete employees earning below 30000
DELETE FROM learning.employees 
WHERE salary<30000;

-- Delete with RETURNING

DELETE FROM learning.customers
WHERE country = 'France'
RETURNING *;


SELECT * FROM learning.customers c 


SELECT * FROM learning.employees 


CREATE TABLE customers (
    customer_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(100),
    country VARCHAR(100)
);
INSERT INTO customers
(customer_name, email, city, country)
VALUES
('Ram', 'ram@gmail.com', 'Kathmandu', 'Nepal'),
('Sita', 'sita.customer@gmail.com', 'Pokhara', 'Nepal'),
('John', 'john@gmail.com', 'Berlin', 'Germany'),
('Emma', 'emma@gmail.com', 'London', 'UK'),
('David', 'david@gmail.com', 'Munich', 'Germany'),
('Anita', 'anita@gmail.com', 'Lalitpur', 'Nepal'),
('Peter', 'peter@gmail.com', 'Paris', 'France');
CREATE TABLE products (
    product_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10,2),
    stock INTEGER
);
INSERT INTO products
(product_name, category, price, stock)
VALUES
('Laptop', 'Electronics', 85000, 10),
('Mouse', 'Electronics', 1200, 50),
('Keyboard', 'Electronics', 2500, 30),
('Office Chair', 'Furniture', 12000, 15),
('Desk', 'Furniture', 18000, 8),
('Monitor', 'Electronics', 22000, 12),
('Notebook', 'Stationery', 150, 100),
('Pen', 'Stationery', 50, 200);

CREATE TABLE orders (
    order_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date DATE,
    status VARCHAR(30)
);

SELECT customer_id FROM learning.customers ORDER BY customer_id;

SELECT employee_id FROM learning.employees ORDER BY employee_id;
INSERT INTO learning.orders
(customer_id, employee_id, order_date, status)
VALUES
(8, 5, '2025-01-10', 'Completed'),
(9, 2, '2025-01-12', 'Completed'),
(10, 7, '2025-02-05', 'Pending'),
(11, 5, '2025-02-15', 'Completed'),
(12, 7, '2025-03-01', 'Cancelled'),
(8, 2, '2025-03-10', 'Completed'),
(13, 5, '2025-04-02', 'Pending'),
(10, 7, '2025-04-15', 'Completed');
SELECT *
FROM learning.orders;
CREATE TABLE order_items (
    order_item_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price NUMERIC(10,2),
    discount NUMERIC(5,2)
);
INSERT INTO learning.order_items
(order_id, product_id, quantity, unit_price, discount)
VALUES
(65, 1, 1, 85000, 5),
(65, 2, 2, 1200, 0),
(66, 4, 1, 12000, 10),
(66, 7, 5, 150, 0),
(67, 6, 1, 22000, 5),
(68, 5, 1, 18000, 0),
(68, 3, 2, 2500, 5),
(69, 1, 1, 85000, 0),
(70, 2, 3, 1200, 0),
(70, 8, 10, 50, 0),
(71, 4, 2, 12000, 10),
(72, 6, 2, 22000, 5); -- shows the statemenet immediately 
SELECT COUNT(*)
FROM learning.order_items;

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;

-- Select all columns from employees
SELECT *
FROM employees;
-- Select specific columns
SELECT employee_id, first_name, last_name, salary
FROM employees;
-- Rename columns using AS
SELECT
employee_id AS id,
first_name AS employee_name,
salary AS monthly_salary
FROM employees;
-- Use DISTINCT to remove duplicate values
SELECT DISTINCT department_id
FROM employees;
-- Employees with salary greater than 50000
SELECT *
FROM employees
WHERE salary > 50000;
-- Employees belonging to department 1
SELECT *
FROM employees
WHERE department_id = 1;
-- Employees with salary between 30000 and 60000
SELECT *
FROM employees
WHERE salary BETWEEN 30000 AND 60000;
-- Employees belonging to department 1 or 2
SELECT *
FROM employees
WHERE department_id IN (1, 2);
-- Employees whose first name starts with A
SELECT *
FROM employees
WHERE first_name ILIKE 'b%'; -- returns the first name staring with the B like in MYSQL


-- TRUNCATE -> Removes all records from a table while keeping the table structure.
TRUNCATE TABLE learning.order_items;
SELECT *FROM learning.order_items

-- 1. UNION -> Combines results from two queries and removes duplicate values.
SELECT location
FROM learning.departments
UNION
SELECT city
FROM learning.customers;

-- 2. UNION ALL -> returns including duplicates
SELECT location
FROM learning.departments
UNION ALL
SELECT city
FROM learning.customers;

/*3. INTERSECT
Returns only the values that exist in both query results.*/
SELECT location
FROM learning.departments
INTERSECT
SELECT city
FROM learning.customers;

/*4. EXCEPT
Returns values from the first query that do not exist in the second query.*/
SELECT location
FROM learning.departments
EXCEPT
SELECT city
FROM learning.customers;














