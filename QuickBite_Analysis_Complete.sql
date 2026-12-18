
-- =====================================================
-- QUICKBITE PROJECT 2 - COMPLETE SQL BUSINESS ANALYSIS
-- Logic Byte Internship | Batch 011
-- Database: SQLite / MySQL 8 compatible queries
-- =====================================================

-- 1. TOTAL ORDERS
SELECT COUNT(*) AS total_orders
FROM orders;

-- 2. MONTHLY REVENUE
SELECT order_month,
       ROUND(SUM(net_revenue), 2) AS revenue
FROM orders
WHERE status = 'Delivered'
GROUP BY order_month
ORDER BY order_month;

-- 3. CITY-WISE ORDERS
SELECT r.city,
       COUNT(o.order_id) AS total_orders,
       SUM(CASE WHEN o.status='Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
       SUM(CASE WHEN o.status='Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.city
ORDER BY total_orders DESC;

-- 4. PAYMENT MODE ANALYSIS
SELECT payment_mode,
       COUNT(*) AS total_orders,
       SUM(CASE WHEN status='Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
       SUM(CASE WHEN status='Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders
FROM orders
GROUP BY payment_mode
ORDER BY total_orders DESC;

-- 5. CANCELLATION REASON ANALYSIS
SELECT cancel_reason,
       COUNT(*) AS total_cancellations
FROM orders
WHERE status='Cancelled'
GROUP BY cancel_reason
ORDER BY total_cancellations DESC;

-- 6. DELIVERY TIME ANALYSIS
SELECT COUNT(*) AS delivered_orders,
       ROUND(AVG(delivery_minutes), 2) AS average_delivery_minutes,
       MIN(delivery_minutes) AS minimum_delivery_minutes,
       MAX(delivery_minutes) AS maximum_delivery_minutes
FROM orders
WHERE status='Delivered'
AND delivery_minutes IS NOT NULL;

-- 7. PROMISED VS ACTUAL DELIVERY
SELECT ROUND(AVG(promised_minutes), 2) AS avg_promised_minutes,
       ROUND(AVG(delivery_minutes), 2) AS avg_actual_minutes,
       SUM(CASE WHEN delivery_minutes > promised_minutes THEN 1 ELSE 0 END) AS late_orders,
       SUM(CASE WHEN delivery_minutes <= promised_minutes THEN 1 ELSE 0 END) AS on_time_orders
FROM orders
WHERE status='Delivered'
AND delivery_minutes IS NOT NULL;

-- 8. LATE DELIVERY BY RESTAURANT CITY
SELECT r.city,
       COUNT(o.order_id) AS measurable_deliveries,
       SUM(CASE WHEN o.is_late=1 THEN 1 ELSE 0 END) AS late_orders,
       ROUND(SUM(CASE WHEN o.is_late=1 THEN 1 ELSE 0 END)*100.0/
       COUNT(o.order_id), 2) AS late_rate_percentage
FROM orders o
JOIN restaurants r ON o.restaurant_id=r.restaurant_id
WHERE o.status='Delivered'
AND o.delivery_minutes IS NOT NULL
GROUP BY r.city
ORDER BY late_rate_percentage DESC;

-- 9. LATE DELIVERY BY VEHICLE TYPE
SELECT r.vehicle_type,
       COUNT(o.order_id) AS measurable_deliveries,
       SUM(CASE WHEN o.is_late=1 THEN 1 ELSE 0 END) AS late_orders,
       ROUND(SUM(CASE WHEN o.is_late=1 THEN 1 ELSE 0 END)*100.0/
       COUNT(o.order_id), 2) AS late_rate_percentage
FROM orders o
LEFT JOIN riders r ON o.rider_id=r.rider_id
WHERE o.status='Delivered'
AND o.delivery_minutes IS NOT NULL
AND o.rider_id IS NOT NULL
GROUP BY r.vehicle_type
ORDER BY late_rate_percentage DESC;

-- 10. LATE DELIVERY BY ORDER HOUR
SELECT order_hour,
       COUNT(*) AS measurable_deliveries,
       SUM(CASE WHEN is_late=1 THEN 1 ELSE 0 END) AS late_orders,
       ROUND(SUM(CASE WHEN is_late=1 THEN 1 ELSE 0 END)*100.0/
       COUNT(*), 2) AS late_rate_percentage
FROM orders
WHERE status='Delivered'
AND delivery_minutes IS NOT NULL
GROUP BY order_hour
ORDER BY order_hour;

-- 11. RESTAURANT CANCELLATION PERFORMANCE
SELECT r.restaurant_id,
       r.restaurant_name,
       r.city,
       COUNT(o.order_id) AS total_orders,
       SUM(CASE WHEN o.status='Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
       SUM(CASE WHEN o.status='Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
       ROUND(SUM(CASE WHEN o.status='Cancelled' THEN 1 ELSE 0 END)*100.0/
       COUNT(o.order_id), 2) AS cancellation_rate
FROM orders o
JOIN restaurants r ON o.restaurant_id=r.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name, r.city
ORDER BY cancellation_rate DESC
LIMIT 15;

-- 12. OVERALL REPEAT CUSTOMER ANALYSIS
WITH customer_summary AS (
    SELECT customer_id,
           COUNT(*) AS delivered_orders
    FROM orders
    WHERE status='Delivered'
    GROUP BY customer_id
)
SELECT COUNT(*) AS total_customers,
       SUM(CASE WHEN delivered_orders>1 THEN 1 ELSE 0 END) AS repeat_customers,
       ROUND(SUM(CASE WHEN delivered_orders>1 THEN 1 ELSE 0 END)*100.0/
       COUNT(*), 2) AS repeat_customer_rate
FROM customer_summary;

-- 13. QUICK50 COUPON COHORT ANALYSIS
WITH ranked_orders AS (
    SELECT customer_id, order_id, order_time, coupon_code,
           ROW_NUMBER() OVER (
               PARTITION BY customer_id
               ORDER BY order_time, order_id
           ) AS order_rank
    FROM orders
    WHERE status='Delivered'
),
customer_summary AS (
    SELECT customer_id,
           MAX(CASE WHEN order_rank=1 THEN coupon_code END) AS first_coupon,
           SUM(CASE WHEN order_rank>1 THEN 1 ELSE 0 END) AS later_delivered_orders
    FROM ranked_orders
    GROUP BY customer_id
)
SELECT CASE WHEN first_coupon='QUICK50'
            THEN 'QUICK50' ELSE 'No QUICK50' END AS coupon_cohort,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN later_delivered_orders>0 THEN 1 ELSE 0 END) AS repeat_customers,
       ROUND(SUM(CASE WHEN later_delivered_orders>0 THEN 1 ELSE 0 END)*100.0/
       COUNT(*), 2) AS repeat_rate_percentage
FROM customer_summary
GROUP BY coupon_cohort
ORDER BY coupon_cohort;

-- 14. FIRST DELIVERY EXPERIENCE VS REPEAT RATE
WITH ranked_orders AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY customer_id
               ORDER BY order_time, order_id
           ) AS order_rank
    FROM orders
    WHERE status='Delivered'
),
customer_summary AS (
    SELECT customer_id,
           MAX(CASE WHEN order_rank=1 THEN is_late END) AS first_order_late,
           COUNT(*) AS delivered_orders
    FROM ranked_orders
    GROUP BY customer_id
)
SELECT CASE WHEN first_order_late=1
            THEN 'First order late'
            ELSE 'First order on time'
       END AS first_delivery_group,
       COUNT(*) AS total_customers,
       SUM(CASE WHEN delivered_orders>1 THEN 1 ELSE 0 END) AS repeat_customers,
       ROUND(SUM(CASE WHEN delivered_orders>1 THEN 1 ELSE 0 END)*100.0/
       COUNT(*), 2) AS repeat_rate_percentage
FROM customer_summary
WHERE first_order_late IS NOT NULL
GROUP BY first_order_late
ORDER BY first_order_late;

-- 15. CANCELLATION RATE BY CITY AND REASON
SELECT r.city,
       o.cancel_reason,
       COUNT(*) AS cancelled_orders,
       ROUND(COUNT(*)*100.0/
       (SELECT COUNT(*) FROM orders x
        JOIN restaurants rx ON x.restaurant_id=rx.restaurant_id
        WHERE rx.city=r.city), 2) AS cancellation_rate_percentage
FROM orders o
JOIN restaurants r ON o.restaurant_id=r.restaurant_id
WHERE o.status='Cancelled'
GROUP BY r.city, o.cancel_reason
ORDER BY r.city, cancelled_orders DESC;

-- 16. LEFT JOIN ROW COUNT VALIDATION
SELECT 'Orders only' AS validation, COUNT(*) AS total_rows
FROM orders
UNION ALL
SELECT 'Orders + Customers LEFT JOIN', COUNT(*)
FROM orders o LEFT JOIN customers c ON o.customer_id=c.customer_id
UNION ALL
SELECT 'Orders + Restaurants LEFT JOIN', COUNT(*)
FROM orders o LEFT JOIN restaurants r ON o.restaurant_id=r.restaurant_id
UNION ALL
SELECT 'Orders + Riders LEFT JOIN', COUNT(*)
FROM orders o LEFT JOIN riders r ON o.rider_id=r.rider_id;

-- 17. MISSING RIDER ASSIGNMENT VALIDATION
SELECT COUNT(*) AS total_orders,
       SUM(CASE WHEN rider_id IS NULL THEN 1 ELSE 0 END) AS unassigned_rider_orders,
       SUM(CASE WHEN rider_id IS NOT NULL THEN 1 ELSE 0 END) AS assigned_rider_orders
FROM orders;
