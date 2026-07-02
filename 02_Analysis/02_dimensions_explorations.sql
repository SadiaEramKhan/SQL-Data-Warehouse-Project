-- Explore all countries of customers
SELECT DISTINCT country
FROM gold.dim_customers

-- Explore all categories " The Major Division"
SELECT DISTINCT category, subcategory, product_name
FROM gold.dim_products
ORDER BY 1,2,3
