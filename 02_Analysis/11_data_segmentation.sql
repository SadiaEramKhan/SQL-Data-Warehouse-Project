/* Segment products into cost ranges and
count how many products falls into each segment*/
WITH product_segment AS (
SELECT 
product_key,
product_name,
cost,
CASE 
	WHEN cost < 100 THEN 'Below 100'
	WHEN cost BETWEEN 100 AND 500 THEN '100-500'
	WHEN cost BETWEEN 500 AND 1000 THEN '500-1000'
	ELSE 'Above 1000'
END cost_range
FROM gold.dim_products
)

SELECT 
cost_range,
COUNT(product_key) total_products
FROM product_segment
GROUP BY cost_range
ORDER  BY total_products DESC

/* Group customers into 3 segments base on their spending behaviour:
 - VIP : Customers with atleast 12 months of history and spending more than 5000
 - Regular : Customers with atleast 12 months of history and spending  5000 or less 
 - New : Customers with a lifespan less than 12 months
 And find the total numbers of customers by each group*/
 WITH customer_segment AS (
 SELECT 
	 c.customer_key,
	 SUM(f.sales_amount) AS total_spending,
	 MIN(order_date) AS first_order,
	 MAX(order_date) AS last_order,
	 DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS lifespan
 FROM gold.fact_sales f
 LEFT JOIN gold.dim_customers c
 ON f.customer_key = c.customer_key
 GROUP BY  c.customer_key
 )
, customer_segment_2 AS(
 SELECT 
 customer_key,
 total_spending,
 lifespan,
 CASE 
	WHEN lifespan >= 12 AND total_spending > 5000 THEN 'VIP'
	WHEN lifespan >=12 AND total_spending <=5000 THEN 'Regular'
	ELSE 'New'
END customer_category
FROM customer_segment )

SELECT 
customer_category,
COUNT(customer_key) AS total_customers
FROM customer_segment_2
GROUP BY customer_category
ORDER BY total_customers DESC