-- Food Delivery Order Performance Analysis
-- PostgreSQL table: food_orders
-- Dataset: 600 fictional practice orders
-- Late order definition: delivery_time_min > promised_delivery_min

-- 1. Dataset size
SELECT COUNT(*) AS total_orders FROM food_orders;

-- 2. Duplicate order IDs (expected: no rows)
SELECT order_id, COUNT(*) AS occurrences
FROM food_orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 3. Order status distribution
SELECT order_status, COUNT(*) AS total_orders
FROM food_orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- 4. Orders by city
SELECT city, COUNT(*) AS total_orders
FROM food_orders
GROUP BY city
ORDER BY total_orders DESC;

-- 5. Missing values in key columns
SELECT
  COUNT(*) FILTER (WHERE city IS NULL) AS missing_city,
  COUNT(*) FILTER (WHERE restaurant IS NULL) AS missing_restaurant,
  COUNT(*) FILTER (WHERE order_status IS NULL) AS missing_status
FROM food_orders;

-- 6. Overall KPIs
SELECT
  COUNT(*) AS total_orders,
  COUNT(*) FILTER (WHERE order_status = 'Delivered') AS delivered_orders,
  COUNT(*) FILTER (WHERE order_status = 'Cancelled') AS cancelled_orders,
  ROUND(COUNT(*) FILTER (WHERE order_status = 'Cancelled') * 100.0
        / NULLIF(COUNT(*), 0), 2) AS cancellation_rate_pct,
  ROUND(AVG(delivery_time_min) FILTER (WHERE order_status = 'Delivered'), 2)
        AS avg_delivery_time_min,
  ROUND(COUNT(*) FILTER (
          WHERE order_status = 'Delivered'
            AND delivery_time_min > promised_delivery_min
        ) * 100.0
        / NULLIF(COUNT(*) FILTER (WHERE order_status = 'Delivered'), 0), 2)
        AS late_delivery_rate_pct
FROM food_orders;

-- 7. City-level delivery performance
SELECT city,
  COUNT(*) AS delivered_orders,
  COUNT(*) FILTER (WHERE delivery_time_min > promised_delivery_min) AS late_orders,
  ROUND(COUNT(*) FILTER (WHERE delivery_time_min > promised_delivery_min) * 100.0
        / NULLIF(COUNT(*), 0), 2) AS late_delivery_rate_pct
FROM food_orders
WHERE order_status = 'Delivered'
GROUP BY city
ORDER BY late_delivery_rate_pct DESC;

-- 8. Restaurant-level delivery performance
SELECT restaurant,
  COUNT(*) AS delivered_orders,
  COUNT(*) FILTER (WHERE delivery_time_min > promised_delivery_min) AS late_orders,
  ROUND(AVG(preparation_time_min), 2) AS avg_preparation_time_min,
  ROUND(COUNT(*) FILTER (WHERE delivery_time_min > promised_delivery_min) * 100.0
        / NULLIF(COUNT(*), 0), 2) AS late_delivery_rate_pct
FROM food_orders
WHERE order_status = 'Delivered'
GROUP BY restaurant
ORDER BY late_delivery_rate_pct DESC;

-- 9. Delivery distance bands
SELECT
  CASE
    WHEN distance_km <= 3 THEN '0-3 KM'
    WHEN distance_km <= 6 THEN '3-6 KM'
    WHEN distance_km <= 10 THEN '6-10 KM'
    ELSE 'Above 10 KM'
  END AS distance_category,
  COUNT(*) AS delivered_orders,
  COUNT(*) FILTER (WHERE delivery_time_min > promised_delivery_min) AS late_orders,
  ROUND(COUNT(*) FILTER (WHERE delivery_time_min > promised_delivery_min) * 100.0
        / NULLIF(COUNT(*), 0), 2) AS late_delivery_rate_pct
FROM food_orders
WHERE order_status = 'Delivered'
GROUP BY distance_category
ORDER BY late_delivery_rate_pct DESC;

-- 10. Preparation-time bands
SELECT
  CASE
    WHEN preparation_time_min <= 15 THEN '0-15 Minutes'
    WHEN preparation_time_min <= 25 THEN '16-25 Minutes'
    ELSE 'Above 25 Minutes'
  END AS preparation_category,
  COUNT(*) AS delivered_orders,
  COUNT(*) FILTER (WHERE delivery_time_min > promised_delivery_min) AS late_orders,
  ROUND(COUNT(*) FILTER (WHERE delivery_time_min > promised_delivery_min) * 100.0
        / NULLIF(COUNT(*), 0), 2) AS late_delivery_rate_pct
FROM food_orders
WHERE order_status = 'Delivered'
GROUP BY preparation_category
ORDER BY late_delivery_rate_pct DESC;

-- 11. Cancellation reasons
SELECT cancellation_reason,
  COUNT(*) AS cancelled_orders,
  ROUND(COUNT(*) * 100.0 /
        NULLIF((SELECT COUNT(*) FROM food_orders
                WHERE order_status = 'Cancelled'), 0), 2)
        AS share_of_cancellations_pct
FROM food_orders
WHERE order_status = 'Cancelled'
GROUP BY cancellation_reason
ORDER BY cancelled_orders DESC;

-- 12. Monthly order volume and late-delivery rate
SELECT DATE_TRUNC('month', order_date)::date AS order_month,
  COUNT(*) AS total_orders,
  COUNT(*) FILTER (WHERE order_status = 'Delivered') AS delivered_orders,
  ROUND(COUNT(*) FILTER (
          WHERE order_status = 'Delivered'
            AND delivery_time_min > promised_delivery_min
        ) * 100.0
        / NULLIF(COUNT(*) FILTER (WHERE order_status = 'Delivered'), 0), 2)
        AS late_delivery_rate_pct
FROM food_orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY order_month;
