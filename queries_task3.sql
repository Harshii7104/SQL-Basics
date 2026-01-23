-- View sample data
SELECT * FROM orders LIMIT 10;

-- Filter by category
SELECT * FROM orders WHERE category = 'Technology';

-- Sort by sales
SELECT * FROM orders ORDER BY sales DESC;

-- Total sales by category
SELECT category, SUM(sales) AS total_sales
FROM orders
GROUP BY category;

-- Categories with high sales
SELECT category, SUM(sales) AS total_sales
FROM orders
GROUP BY category
HAVING SUM(sales) > 100000;

-- Top 5 customers
SELECT customer_name, SUM(sales) AS total_spend
FROM orders
GROUP BY customer_name
ORDER BY total_spend DESC
LIMIT 5;
