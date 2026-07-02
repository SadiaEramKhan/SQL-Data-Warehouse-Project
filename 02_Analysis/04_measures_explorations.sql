-- Report that shows all the key metrices of the business
SELECT 'Total Sales' AS measure_name, SUM(sales_amount) AS measure_value FROM gold.fact_sales
UNION ALL 
SELECT 'Total Quantity', SUM(quantity)  FROM gold.fact_sales
UNION ALL
SELECT 'Avg Price', AVG(price) FROM gold.fact_sales
UNION ALL 
SELECT 'Total Nr Orders', COUNT(DISTINCT order_number) FROM gold.fact_sales
UNION ALL
SELECT 'Total Nr Products', COUNT(product_key) FROM gold.dim_products
UNION ALL
SELECT 'Total Nr Customers', COUNT(customer_key) FROM gold.dim_customers
