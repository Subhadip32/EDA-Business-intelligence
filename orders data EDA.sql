USE sdp;
SELECT * FROM orders;

SELECT COUNT(*) FROM orders;

SELECT COUNT(*) AS total_orders, SUM(revenue) AS total_revenue FROM orders;

SELECT AVG(revenue) AS avg_order_value FROM orders;

SELECT product_id, SUM(revenue) AS total_revenue
FROM orders
GROUP BY product_id
ORDER BY total_revenue DESC
LIMIT 5;

SELECT str_to_date('%Y-%m', order_date) AS month,
       SUM(revenue) AS monthly_revenue,
       COUNT(*) AS order_count
FROM orders
GROUP BY month
ORDER BY month;

SELECT str_to_date('%Y-%m', order_date) AS month,
       AVG(revenue) AS avg_order_value
FROM orders
GROUP BY month;

SELECT discount,
       COUNT(*) AS num_orders,
       SUM(revenue) AS total_revenue,
       AVG(revenue) AS avg_revenue
FROM orders
GROUP BY discount
ORDER BY discount;

SELECT user_id, SUM(revenue) AS lifetime_value
FROM orders
GROUP BY user_id
ORDER BY lifetime_value DESC
LIMIT 5;

SELECT order_id, user_id, order_date, revenue
FROM orders
WHERE revenue > 150
ORDER BY revenue DESC;

-- Revenue per month
WITH monthly AS (
  SELECT str_to_date('%Y-%m', order_date) AS month,
         SUM(revenue) AS revenue
  FROM orders
  GROUP BY month
)
SELECT month,
       revenue,
       LAG(revenue, 1) OVER (ORDER BY month) AS prev_month_revenue,
       ROUND((revenue - LAG(revenue, 1) OVER (ORDER BY month)) / LAG(revenue, 1) OVER (ORDER BY month) * 100, 2) AS percent_change
FROM monthly;

SELECT SUM(revenue) FROM orders;

-- Discount impact table
SELECT discount,
       ROUND(SUM(revenue),2) AS total_revenue,
       COUNT(*) AS order_count,
       ROUND(AVG(revenue), 2) AS avg_revenue_per_order
FROM orders
GROUP BY discount
ORDER BY discount;

-- Discount % that generated the highest total revenue
SELECT discount, SUM(revenue) AS total_revenue
FROM orders
GROUP BY discount
ORDER BY total_revenue DESC
LIMIT 1;

-- Discount % that generated the lowest total revenue
SELECT discount, SUM(revenue) AS total_revenue
FROM orders
GROUP BY discount
ORDER BY total_revenue ASC
LIMIT 1;




