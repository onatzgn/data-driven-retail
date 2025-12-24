-- 1) Total orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 2) Revenue by city (Delivered only)
SELECT city,
       ROUND(SUM(quantity * unit_price), 2) AS revenue
FROM orders
WHERE status = 'Delivered'
GROUP BY city
ORDER BY revenue DESC;

-- 3) Revenue by category
SELECT category,
       COUNT(*) AS order_count,
       ROUND(SUM(quantity * unit_price), 2) AS revenue
FROM orders
WHERE status = 'Delivered'
GROUP BY category
ORDER BY revenue DESC;

-- 4) Top 5 customers by spend
SELECT customer_id,
       ROUND(SUM(quantity * unit_price), 2) AS total_spent
FROM orders
WHERE status = 'Delivered'
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- 5) Orders by payment method
SELECT payment,
       COUNT(*) AS order_count
FROM orders
GROUP BY payment
ORDER BY order_count DESC;

-- 6) Return/Cancel rate
SELECT
  ROUND(100.0 * SUM(CASE WHEN status IN ('Returned','Cancelled') THEN 1 ELSE 0 END) / COUNT(*), 2) AS refund_cancel_rate_pct
FROM orders;

-- 7) Average order value (Delivered)
SELECT
  ROUND(AVG(quantity * unit_price), 2) AS avg_order_value
FROM orders
WHERE status = 'Delivered';

-- 8) Daily revenue
SELECT order_date,
       ROUND(SUM(quantity * unit_price), 2) AS daily_revenue
FROM orders
WHERE status = 'Delivered'
GROUP BY order_date
ORDER BY order_date;

-- 9) Value segmentation
SELECT order_id,
       (quantity * unit_price) AS order_value,
       CASE
         WHEN (quantity * unit_price) >= 1200 THEN 'High'
         WHEN (quantity * unit_price) >= 400  THEN 'Medium'
         ELSE 'Low'
       END AS value_segment
FROM orders
ORDER BY order_value DESC;

-- 10) Cities with revenue >= 1500
SELECT city,
       ROUND(SUM(quantity * unit_price), 2) AS revenue
FROM orders
WHERE status = 'Delivered'
GROUP BY city
HAVING SUM(quantity * unit_price) >= 1500
ORDER BY revenue DESC;
