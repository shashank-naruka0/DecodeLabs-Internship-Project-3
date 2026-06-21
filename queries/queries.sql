/* ============================================================
   PROJECT 3: SQL DATA ANALYSIS — E-COMMERCE ORDERS DATASET
   Table: orders  (1,200 rows)
   Author: Shashank
   ============================================================
   This file is organized into 5 sections that map directly to
   the project requirements:
     1. Basic SELECT queries
     2. Filtering with WHERE
     3. Sorting with ORDER BY
     4. Grouping with GROUP BY
     5. Aggregations (COUNT, SUM, AVG) and combined analysis
   ============================================================ */


/* ============================================================
   SECTION 1: BASIC SELECT QUERIES
   ============================================================ */

-- 1.1 Preview the full dataset structure
SELECT *
FROM orders
LIMIT 10;

-- 1.2 Select only the columns relevant to revenue analysis
SELECT order_id, order_date, product, quantity, unit_price, total_price
FROM orders
LIMIT 10;

-- 1.3 List all distinct products sold
SELECT DISTINCT product
FROM orders;

-- 1.4 List all distinct order statuses
SELECT DISTINCT order_status
FROM orders;


/* ============================================================
   SECTION 2: FILTERING WITH WHERE
   ============================================================ */

-- 2.1 All orders that were Cancelled
SELECT order_id, customer_id, product, total_price, order_status
FROM orders
WHERE order_status = 'Cancelled';

-- 2.2 High-value orders above ₹2,500
SELECT order_id, customer_id, product, total_price
FROM orders
WHERE total_price > 2500;

-- 2.3 Orders paid using Credit Card AND successfully Delivered
SELECT order_id, customer_id, payment_method, order_status, total_price
FROM orders
WHERE payment_method = 'Credit Card'
  AND order_status = 'Delivered';

-- 2.4 Orders that used a real coupon (excluding "No Coupon")
SELECT order_id, coupon_code, total_price
FROM orders
WHERE coupon_code != 'No Coupon';

-- 2.5 Orders placed in 2024 only
SELECT order_id, order_date, total_price
FROM orders
WHERE order_date BETWEEN '2024-01-01' AND '2024-12-31';

-- 2.6 Orders for Laptop or Phone with quantity greater than 3
SELECT order_id, product, quantity, total_price
FROM orders
WHERE product IN ('Laptop', 'Phone')
  AND quantity > 3;


/* ============================================================
   SECTION 3: SORTING WITH ORDER BY
   ============================================================ */

-- 3.1 Top 10 highest value orders
SELECT order_id, customer_id, product, total_price
FROM orders
ORDER BY total_price DESC
LIMIT 10;

-- 3.2 Most recent orders first
SELECT order_id, order_date, product, total_price
FROM orders
ORDER BY order_date DESC
LIMIT 10;

-- 3.3 Orders sorted by product (A–Z), then by price (high to low)
SELECT order_id, product, total_price
FROM orders
ORDER BY product ASC, total_price DESC;

-- 3.4 Cheapest orders (useful for spotting outliers/errors)
SELECT order_id, product, total_price
FROM orders
ORDER BY total_price ASC
LIMIT 10;


/* ============================================================
   SECTION 4: GROUPING WITH GROUP BY
   ============================================================ */

-- 4.1 Number of orders per product
SELECT product, COUNT(*) AS order_count
FROM orders
GROUP BY product;

-- 4.2 Number of orders per order status
SELECT order_status, COUNT(*) AS order_count
FROM orders
GROUP BY order_status;

-- 4.3 Number of orders per payment method
SELECT payment_method, COUNT(*) AS order_count
FROM orders
GROUP BY payment_method;

-- 4.4 Number of orders per referral source
SELECT referral_source, COUNT(*) AS order_count
FROM orders
GROUP BY referral_source;

-- 4.5 Orders and revenue by year
SELECT strftime('%Y', order_date) AS order_year, COUNT(*) AS order_count
FROM orders
GROUP BY order_year;


/* ============================================================
   SECTION 5: AGGREGATIONS — COUNT, SUM, AVG (+ combined analysis)
   ============================================================ */

-- 5.1 Overall summary: total orders, total revenue, average order value
SELECT
    COUNT(*)            AS total_orders,
    SUM(total_price)    AS total_revenue,
    AVG(total_price)    AS avg_order_value
FROM orders;

-- 5.2 Revenue and average order value by product, ranked by revenue
SELECT
    product,
    COUNT(*)                AS total_orders,
    SUM(total_price)        AS total_revenue,
    ROUND(AVG(total_price),2) AS avg_order_value,
    SUM(quantity)            AS total_units_sold
FROM orders
GROUP BY product
ORDER BY total_revenue DESC;

-- 5.3 Revenue by payment method
SELECT
    payment_method,
    COUNT(*)                  AS total_orders,
    SUM(total_price)          AS total_revenue,
    ROUND(AVG(total_price),2) AS avg_order_value
FROM orders
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- 5.4 Revenue lost to Cancelled and Returned orders
SELECT
    order_status,
    COUNT(*)           AS order_count,
    SUM(total_price)    AS revenue_impact
FROM orders
WHERE order_status IN ('Cancelled', 'Returned')
GROUP BY order_status;

-- 5.5 Coupon effectiveness: average order value by coupon used
SELECT
    coupon_code,
    COUNT(*)                  AS total_orders,
    ROUND(AVG(total_price),2) AS avg_order_value,
    SUM(total_price)          AS total_revenue
FROM orders
GROUP BY coupon_code
ORDER BY total_revenue DESC;

-- 5.6 Best referral source by average order value (min. 50 orders, using HAVING)
SELECT
    referral_source,
    COUNT(*)                   AS total_orders,
    ROUND(AVG(total_price), 2) AS avg_order_value
FROM orders
GROUP BY referral_source
HAVING COUNT(*) >= 50
ORDER BY avg_order_value DESC;

-- 5.7 Top 5 customers by total amount spent
SELECT
    customer_id,
    COUNT(*)           AS total_orders,
    SUM(total_price)   AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- 5.8 Monthly revenue trend (year-month)
SELECT
    strftime('%Y-%m', order_date) AS year_month,
    COUNT(*)                       AS total_orders,
    SUM(total_price)               AS monthly_revenue
FROM orders
GROUP BY year_month
ORDER BY year_month;

-- 5.9 Average quantity and average unit price per product
SELECT
    product,
    ROUND(AVG(quantity), 2)    AS avg_quantity_per_order,
    ROUND(AVG(unit_price), 2)  AS avg_unit_price
FROM orders
GROUP BY product
ORDER BY avg_unit_price DESC;

-- 5.10 Delivered-order revenue only, by product (WHERE + GROUP BY + SUM together)
SELECT
    product,
    COUNT(*)            AS delivered_orders,
    SUM(total_price)    AS delivered_revenue
FROM orders
WHERE order_status = 'Delivered'
GROUP BY product
ORDER BY delivered_revenue DESC;
