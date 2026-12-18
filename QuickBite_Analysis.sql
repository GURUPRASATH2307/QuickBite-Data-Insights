
-- QUICKBITE PROJECT 2
-- SQL BUSINESS ANALYSIS
-- Batch 011

-- 1. Total Orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 2. Monthly Revenue
SELECT order_month,
       ROUND(SUM(net_revenue), 2) AS revenue
FROM orders
WHERE status = 'Delivered'
GROUP BY order_month
ORDER BY order_month;

-- 3. City-wise Orders
SELECT r.city,
       COUNT(o.order_id) AS total_orders,
       SUM(CASE WHEN o.status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
       SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders
FROM orders o
JOIN restaurants r
ON o.restaurant_id = r.restaurant_id
GROUP BY r.city
ORDER BY total_orders DESC;

-- 4. Payment Mode Analysis
SELECT payment_mode,
       COUNT(*) AS total_orders,
       SUM(CASE WHEN status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
       SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders
FROM orders
GROUP BY payment_mode
ORDER BY total_orders DESC;

-- 5. Cancellation Reason Analysis
SELECT cancel_reason,
       COUNT(*) AS total_cancellations
FROM orders
WHERE status = 'Cancelled'
GROUP BY cancel_reason
ORDER BY total_cancellations DESC;

-- 6. Delivery Time Analysis
SELECT COUNT(*) AS delivered_orders,
       ROUND(AVG(delivery_minutes), 2) AS average_delivery_minutes,
       MIN(delivery_minutes) AS minimum_delivery_minutes,
       MAX(delivery_minutes) AS maximum_delivery_minutes
FROM orders
WHERE status = 'Delivered'
AND delivery_minutes IS NOT NULL;

-- 7. Promised vs Actual Delivery
SELECT ROUND(AVG(promised_minutes), 2) AS avg_promised_minutes,
       ROUND(AVG(delivery_minutes), 2) AS avg_actual_minutes,
       SUM(CASE WHEN delivery_minutes > promised_minutes THEN 1 ELSE 0 END) AS late_orders,
       SUM(CASE WHEN delivery_minutes <= promised_minutes THEN 1 ELSE 0 END) AS on_time_orders
FROM orders
WHERE status = 'Delivered'
AND delivery_minutes IS NOT NULL;
