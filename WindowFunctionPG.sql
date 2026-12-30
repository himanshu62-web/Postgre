	-- 1. Aggregate window functions
	
	-- Example 1: Find total revenue and display it alongside every order.
	SELECT 
	order_id,
	customer_name,
	total_amount,
	sum(total_amount) OVER() AS overall_revenue
	FROM sales_data;
	
	-- Example 2: Calculate the average order amount for each country
	SELECT 
	customer_name,
	customer_country,
	total_amount,
	AVG(total_amount) over(PARTITION BY customer_county) AS country_avg_order
	FROM sales_data;
	
	--Example 3: Count how many orders belong to each customer.
	SELECT
  customer_id,
  customer_name,
  order_id,
  COUNT(*) OVER(PARTITION BY customer_id) AS customer_order_count
FROM sales_data;


-- rank()

-- Rank orders based on total amount (highest first).
SELECT 
order_id,
customer_name,
total_amount,
rank() OVER(ORDER BY total_amount DESC) AS sales_ranks 
FROM sales_data

-- dense_rank()
SELECT 
order_id,
customer_name,
dense_rank() OVER (ORDER BY total_amount DESC) AS sales_ranks
FROM sales_data;

-- row_number()
SELECT 
order_id,
customer_name,
total_amount, 
row_number() OVER( ORDER BY total_amount desc) AS row_number
FROM sales_data;

-- percent rank()
SELECT 
customer_name,
total_amount,
round(percent_rank() over(ORDER BY total_amount desc):: NUMERIC,2 )AS Percentage_rank  -- convert the result into numeric datatype                 
FROM sales_data;
-- 6. CUME_DIST()
SELECT 
customer_name,
total_amount,
round(cume_dist() over(ORDER BY total_amount desc):: NUMERIC,2 )AS cumulative_distribution             
FROM sales_data;

-- first_value()
-- Example: Find the highest order amount in the entire sales table.
SELECT 
customer_name,
product_name,
total_amount,
first_value(total_amount) OVER (ORDER BY total_amount desc) AS highest_order_amount
FROM sales_data;

-- last value 
SELECT 
customer_name,
product_name,
total_amount,
LAST_VALUE(total_amount) OVER (ORDER BY total_amount DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING --start from first then following table 
) AS lowest_order_amount
FROM sales_data;
 --lag
SELECT
customer_name,
order_date,
total_amount,
LAG(total_amount) OVER(
ORDER BY order_date, order_id) AS previous_order_amount
FROM sales_data;
-- lead (opp of lag)
SELECT
customer_name,
order_date,
total_amount,
LEAD(total_amount) OVER(
ORDER BY order_date,order_id) AS next_order_amount
FROM sales_data;

SELECT * FROM sales_data
