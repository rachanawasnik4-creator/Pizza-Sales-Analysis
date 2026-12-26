-- Pizza Sales Analysis | MySQL | 2015
-- Run USE first, then select any numbered query or run the whole script.
USE Pizza_Sales;

-- KEY PERFORMANCE INDICATORS

-- 01. Total revenue
SELECT SUM(total_price) AS total_revenue
FROM pizza_sales;

-- 02. Average order value
SELECT ROUND(SUM(total_price) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS average_order_value
FROM pizza_sales;

-- 03. Total pizzas sold
SELECT SUM(quantity) AS total_pizzas_sold
FROM pizza_sales;

-- 04. Total orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales;

-- 05. Average pizzas per order
SELECT ROUND(SUM(quantity) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS avg_pizzas_per_order
FROM pizza_sales;

-- ORDER TRENDS

-- 06. One bar per recorded date
SELECT order_date, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY order_date
ORDER BY order_date;

-- 07. Compare weekdays across the year
SELECT DAYNAME(order_date) AS day_name, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY WEEKDAY(order_date), DAYNAME(order_date)
ORDER BY WEEKDAY(order_date);

-- 08. Monthly orders
SELECT MONTHNAME(order_date) AS month_name, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date);

-- 09. Hourly orders across all dates
SELECT HOUR(order_time) AS hour_of_day, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY hour_of_day
ORDER BY hour_of_day;

-- SALES BY CATEGORY AND SIZE

-- 10. Revenue share by pizza_category
SELECT pizza_category, SUM(total_price) AS revenue,
       ROUND(100 * SUM(total_price) / (SELECT SUM(total_price) FROM pizza_sales), 2) AS sales_percent
FROM pizza_sales
GROUP BY pizza_category
ORDER BY revenue DESC;

-- 11. Revenue share by pizza_size
SELECT pizza_size, SUM(total_price) AS revenue,
       ROUND(100 * SUM(total_price) / (SELECT SUM(total_price) FROM pizza_sales), 2) AS sales_percent
FROM pizza_sales
GROUP BY pizza_size
ORDER BY revenue DESC;

-- 12. Units by category
SELECT pizza_category, SUM(quantity) AS pizzas_sold
FROM pizza_sales
GROUP BY pizza_category
ORDER BY pizzas_sold DESC;

-- TOP AND BOTTOM FIVE PIZZAS

-- 13. Top five by revenue
SELECT pizza_name, SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue DESC, pizza_name ASC
LIMIT 5;

-- 14. Top five by pizzas sold
SELECT pizza_name, SUM(quantity) AS total_quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_quantity DESC, pizza_name ASC
LIMIT 5;

-- 15. Top five by orders containing the pizza
SELECT pizza_name, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_orders DESC, pizza_name ASC
LIMIT 5;

-- 16. Bottom five by revenue
SELECT pizza_name, SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue ASC, pizza_name ASC
LIMIT 5;

-- 17. Bottom five by pizzas sold
SELECT pizza_name, SUM(quantity) AS total_quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_quantity ASC, pizza_name ASC
LIMIT 5;

-- 18. Bottom five by orders containing the pizza
SELECT pizza_name, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_orders ASC, pizza_name ASC
LIMIT 5;

-- OPTIONAL DATA CHECKS

-- 19. Preview ten records
SELECT * FROM pizza_sales ORDER BY pizza_id LIMIT 10;

-- 20. Check weekday names
SELECT order_date, DAYNAME(order_date) AS day_name
FROM pizza_sales ORDER BY pizza_id LIMIT 10;
