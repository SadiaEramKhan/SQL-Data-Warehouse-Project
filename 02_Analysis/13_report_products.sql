/*
===================================================================================
Product report
===================================================================================
Purpose
	- This report concolidate key product metrics and behaviour

Highlight:
	1.Gather essential fields such as product name, category, sub-category and cost
	2.Segments product by revenue to identify High-Performers, Mid-Range or Low-Performers
	3.Aggregates product level metrices
		- total orders
		- total sales
		- total quantity sold
		- total customers (unique)
		- lifespan (in months)
	4.Calculate valuable KPIs
		- recency (months since last sales)
		- average order revenue (AOR)
		- average monthly revenue 
======================================================================================
*/


IF OBJECT_ID('gold.product_report' , 'V') IS NOT NULL
DROP VIEW gold.product_report;
GO 
CREATE VIEW gold.product_report AS


WITH base_query AS (
/*------------------------------------------------------------------------------------
Base Query : Retrieve core columns from the tables
--------------------------------------------------------------------------------------
*/

SELECT 
p.product_key,
p.product_name,
p.category,
p.subcategory,
p.cost,
f.order_number,
f.sales_amount,
f.order_date,
f.quantity,
f.price
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
ON f.product_key = p.product_key
WHERE order_date IS NOT NULL
)
, product_aggregations AS (
/*---------------------------------------------------------------------------------
Product Aggregation : Summarize key metrices at product level
-----------------------------------------------------------------------------------
*/

SELECT
product_key,
product_name,
category,
subcategory,
cost,
COUNT(DISTINCT order_number) AS total_orders,
SUM(sales_amount) AS total_sales,
MAX(order_date) AS last_order_date,
DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS lifespan,
SUM(quantity) AS total_quantity,
ROUND(AVG(CAST(sales_amount AS FLOAT)/NULLIF(quantity,0)), 2) AS avg_selling_price
FROM base_query
GROUP BY product_key,
product_name,
category,
subcategory,
cost
)
/* --------------------------------------------------------------------------------
Final Result : Combine all products results into one output
-----------------------------------------------------------------------------------
*/

SELECT 
product_key,
product_name,
category,
subcategory,
cost,
total_orders,
total_sales,
DATEDIFF(MONTH,last_order_date, GETDATE()) AS recency,
CASE 
	WHEN total_sales > 50000 THEN 'High-Performer'
	WHEN total_sales >= 10000 THEN 'Mid-Range'
	ELSE 'Low-Performer'
END AS product_segment,
lifespan,
total_quantity,
avg_selling_price,
-- Compute average order revenue
CASE
WHEN total_orders = 0 THEN 0
ELSE total_sales/total_orders
END AS avg_order_revenue,
-- Compute average monthly revenue
CASE 
WHEN lifespan = 0 THEN total_sales
ELSE total_sales/lifespan
END AS avg_monthly_revenue
FROM product_aggregations