-- Which categories countributes the most to overall sales
WITH category_sales AS(
SELECT 
category,
SUM(s.sales_amount) AS total_sales
FROM gold.fact_sales s
LEFT JOIN  gold.dim_products p
ON p.product_key = s.product_key
GROUP  BY category )

SELECT 
category,
total_sales,
SUM(total_sales) OVER() AS overall_sales,
CONCAT(ROUND((CAST(total_sales AS FLOAT) / SUM(total_sales) OVER()) * 100, 3),'%') AS percentage_of_total
FROM category_sales
ORDER BY total_sales DESC