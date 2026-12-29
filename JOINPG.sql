--1. INNER JOIN
--Exercise 1: Customer order details
SELECT
c.customer_name,
o.order_id,
o.order_date
FROM customer_3nf c
INNER JOIN order_3nf o
ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

-- Exercise 2: Product supplier details
SELECT
p.product_name,
s.supplier_name,
s.supplier_country
FROM product_3nf p
INNER JOIN supplier_3nf s
ON p.supplier_id = s.supplier_id;

-- Exercise 3: Employee and Order
SELECT
e.employee_name,
e.employee_dept,
o.order_id,
o.order_status
FROM employee_3nf e
INNER JOIN order_3nf o
ON e.employee_id = o.employee_id
LIMIT 15;

-- 2. LEFT JOIN
SELECT
c.customer_name,
c.customer_email,
o.order_id,
o.order_date
FROM customer_3nf c
LEFT JOIN order_3nf o
ON c.customer_id = o.customer_id
LIMIT 10;

/*
Exercise 2: All products and their suppliers
Include all products, even if a product has no matching supplier.

*/
SELECT
p.product_name,
p.product_category,
s.supplier_name,
s.supplier_country
FROM product_3nf p
LEFT JOIN supplier_3nf s
ON p.supplier_id = s.supplier_id;
/*3. RIGHT JOIN
Exercise 1: All orders and customer details
Include all orders, even if there is no matching customer.*/
SELECT
o.order_id,
o.order_date,
c.customer_name,
o.order_status
FROM customer_3nf c
RIGHT JOIN order_3nf o
ON c.customer_id = o.customer_id;

/*Exercise 2: All suppliers and their products

Include all suppliers, even those without products.*/
SELECT
s.supplier_name,
s.supplier_country,
p.product_name,
p.product_category
FROM product_3nf p
RIGHT JOIN supplier_3nf s
ON p.supplier_id = s.supplier_id;

/*4. FULL OUTER JOIN

Exercise 1: Complete customer and order list

Requirements:

Include all customers, even without orders.

Include all orders, even without matching customers.

Include matching customer and order records.*/
SELECT
c.customer_name,
o.order_id,
o.order_date
FROM customer_3nf c
FULL OUTER JOIN order_3nf o
 ON c.customer_id = o.customer_id;

-- 5. MULTIPLE TABLE JOIN

SELECT
    o.order_id,
    o.order_date,
    oi.total_amount,
    c.customer_name,
    c.customer_email,
    p.product_name,
    p.product_category,
    oi.unit_price,
    s.supplier_name,
    e.employee_name,
    e.employee_dept
FROM order_3nf o
LEFT JOIN customer_3nf c
    ON o.customer_id = c.customer_id
LEFT JOIN order_item_3nf oi
    ON o.order_id = oi.order_id
LEFT JOIN product_3nf p
    ON oi.product_id = p.product_id
LEFT JOIN supplier_3nf s
    ON p.supplier_id = s.supplier_id
LEFT JOIN employee_3nf e
    ON o.employee_id = e.employee_id;




