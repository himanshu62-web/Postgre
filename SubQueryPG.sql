SELECT current_database();

--A. Scalar subquery
SELECT AVG(total_amount)
FROM order_item_3nf;

-- B. Single-column
SELECT customer_id
FROM order_3nf;

-- C. Row subquery
SELECT customer_id,order_date
FROM order_3nf
ORDER BY order_id 
LIMIT 10;

-- D. Table subquery
SELECT
order_id,
order_date
FROM order_3nf;

-- 3. FROM clause
-- TASK 1: Find products whose average selling price is higher than the overall average price.

-- main query 
SELECT * FROM ( 
-- sub query 
SELECT 
	p.product_id,
	p.product_name,
	avg(oi.unit_price) AS avg_product_price
FROM product_3nf p 
INNER JOIN order_item_3nf oi
	ON p.product_id = oi.product_id
GROUP BY 
	p.product_id,
	p.product_name
) AS t
WHERE t.avg_product_price > (SELECT AVG(unit_price)
FROM order_item_3nf oi
)
ORDER BY t.avg_product_price desc
-- TASK 2: Rank customers based on their total sales
SELECT * FROM t;
SELECT *,
	rank() OVER (
	ORDER BY total_sales DESC
) AS customer_rank
FROM (
SELECT 
	o.customer_id,
	c.customer_name,
	sum(oi.total_amount) AS total_sales
FROM order_3nf o 
INNER JOIN customer_3nf c
ON o.customer_id = c.customer_id
INNER JOIN order_item_3nf oi 
ON o.order_id= oi.order_id
GROUP BY 
o.customer_id,
c.customer_name
) AS t; 


SELECT * FROM customer_3nf;

SELECT *, rank() over(ORDER BY customer_id ) AS hamansu
FROM customer_3nf ;

-- 3. SELECT clause
-- TASK 3: Show product IDs, product names, prices, and total number of orders.

SELECT
p.product_id,
p.product_name,
(
SELECT avg(oi.unit_price)
FROM order_item_3nf oi
WHERE oi.product_id = p.product_id
) AS avg_product_price,
(
SELECT count(*) FROM order_3nf o
) AS total_orders
FROM product_3nf p;









