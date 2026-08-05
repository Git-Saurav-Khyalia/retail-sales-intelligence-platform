USE retail_sales;
-- SHOW TABLES;
-- SELECT
--     ROUND(SUM(payment_value), 2) AS total_revenue
-- FROM payments;
-- SELECT
--     COUNT(*) AS total_orders
-- FROM orders;
-- SELECT
--     COUNT(*) AS total_customers
-- FROM customers;
-- SELECT
--     ROUND(SUM(payment_value) / COUNT(DISTINCT order_id), 2) AS average_order_value
-- FROM payments;
-- SELECT
--     COUNT(*) AS total_sellers
-- FROM sellers;
-- SELECT
--     COUNT(*) AS total_products
-- FROM products;
-- SELECT
--     ROUND(AVG(review_score), 2) AS average_rating
-- FROM reviews;
-- 1. New Customers by Year

-- SELECT
--     YEAR(order_purchase_timestamp) AS year,
--     COUNT(DISTINCT customer_id) AS new_customers
-- FROM orders
-- GROUP BY YEAR(order_purchase_timestamp)
-- ORDER BY year;
-- 2. New Customers by Month

-- SELECT
--     DATE_FORMAT(order_purchase_timestamp,'%Y-%m') AS month,
--     COUNT(DISTINCT customer_id) AS customers
-- FROM orders
-- GROUP BY month
-- ORDER BY month;
-- 3. Top 10 Cities by Customers

-- SELECT
--     c.customer_city,
--     COUNT(DISTINCT c.customer_unique_id) AS customers
-- FROM customers c
-- GROUP BY c.customer_city
-- ORDER BY customers DESC
-- LIMIT 10;
-- 4. Top 10 States by Customers

-- SELECT
--     customer_state,
--     COUNT(DISTINCT customer_unique_id) AS customers
-- FROM customers
-- GROUP BY customer_state
-- ORDER BY customers DESC
-- LIMIT 10;
-- 5. Customers with Multiple Orders

-- SELECT
--     c.customer_unique_id,
--     COUNT(o.order_id) AS total_orders
-- FROM customers c
-- JOIN orders o
-- ON c.customer_id = o.customer_id
-- GROUP BY c.customer_unique_id
-- HAVING COUNT(o.order_id) > 1
-- ORDER BY total_orders DESC;
-- 6. Repeat Customer Rate

-- SELECT
-- ROUND(
-- 100 * COUNT(*) /
-- (SELECT COUNT(DISTINCT customer_unique_id)
-- FROM customers),2) AS repeat_customer_percentage
-- FROM
-- (
-- SELECT
-- c.customer_unique_id
-- FROM customers c
-- JOIN orders o
-- ON c.customer_id=o.customer_id
-- GROUP BY c.customer_unique_id
-- HAVING COUNT(o.order_id)>1
-- )t;

-- ==========================================================
-- PRODUCT ANALYSIS
-- ==========================================================

-- 1. Top 10 Best Selling Products

-- SELECT
--     oi.product_id,
--     COUNT(*) AS total_sales
-- FROM order_items oi
-- GROUP BY oi.product_id
-- ORDER BY total_sales DESC
-- LIMIT 10;

-- 2. Top 10 Product Categories

-- SELECT
--     t.product_category_name_english,
--     COUNT(*) AS total_orders
-- FROM products p
-- JOIN translation t
-- ON p.product_category_name = t.product_category_name
-- JOIN order_items oi
-- ON p.product_id = oi.product_id
-- GROUP BY t.product_category_name_english
-- ORDER BY total_orders DESC
-- LIMIT 10;

-- 3. Revenue by Product Category

-- SELECT
--     t.product_category_name_english,
--     ROUND(SUM(oi.price),2) AS revenue
-- FROM order_items oi
-- JOIN products p
-- ON oi.product_id=p.product_id
-- JOIN translation t
-- ON p.product_category_name=t.product_category_name
-- GROUP BY t.product_category_name_english
-- ORDER BY revenue DESC;

-- 4. Average Product Price by Category

-- SELECT
--     t.product_category_name_english,
--     ROUND(AVG(oi.price),2) AS average_price
-- FROM order_items oi
-- JOIN products p
-- ON oi.product_id=p.product_id
-- JOIN translation t
-- ON p.product_category_name=t.product_category_name
-- GROUP BY t.product_category_name_english
-- ORDER BY average_price DESC;

-- 5. Highest Freight Categories

-- SELECT
--     t.product_category_name_english,
--     ROUND(AVG(oi.freight_value),2) AS avg_freight
-- FROM order_items oi
-- JOIN products p
-- ON oi.product_id=p.product_id
-- JOIN translation t
-- ON p.product_category_name=t.product_category_name
-- GROUP BY t.product_category_name_english
-- ORDER BY avg_freight DESC;

-- 6. Most Expensive Products Sold

-- SELECT
--     product_id,
--     MAX(price) AS highest_price
-- FROM order_items
-- GROUP BY product_id
-- ORDER BY highest_price DESC
-- LIMIT 20;

-- 7. Cheapest Products Sold

-- SELECT
--     product_id,
--     MIN(price) AS lowest_price
-- FROM order_items
-- GROUP BY product_id
-- ORDER BY lowest_price
-- LIMIT 20;

-- 8. Number of Products in Each Category

-- SELECT
--     t.product_category_name_english,
--     COUNT(*) AS products
-- FROM products p
-- JOIN translation t
-- ON p.product_category_name=t.product_category_name
-- GROUP BY t.product_category_name_english
-- ORDER BY products DESC;

-- 9. Products Never Sold

-- SELECT
--     p.product_id
-- FROM products p
-- LEFT JOIN order_items oi
-- ON p.product_id=oi.product_id
-- WHERE oi.product_id IS NULL;

-- 10. Average Basket Size

-- SELECT
-- ROUND(AVG(items_per_order),2) AS avg_items_per_order
-- FROM
-- (
-- SELECT
-- order_id,
-- COUNT(*) AS items_per_order
-- FROM order_items
-- GROUP BY order_id
-- )t;

-- ==========================================================
-- SELLER ANALYSIS
-- ==========================================================

-- 1. Top 10 Sellers by Revenue

-- SELECT
--     oi.seller_id,
--     ROUND(SUM(oi.price),2) AS revenue
-- FROM order_items oi
-- GROUP BY oi.seller_id
-- ORDER BY revenue DESC
-- LIMIT 10;

-- 2. Top 10 Sellers by Orders

-- SELECT
--     seller_id,
--     COUNT(DISTINCT order_id) AS total_orders
-- FROM order_items
-- GROUP BY seller_id
-- ORDER BY total_orders DESC
-- LIMIT 10;

-- 3. Average Revenue per Seller

-- SELECT
--     ROUND(AVG(revenue),2) AS average_revenue
-- FROM
-- (
-- SELECT
-- seller_id,
-- SUM(price) AS revenue
-- FROM order_items
-- GROUP BY seller_id
-- )t;

-- 4. Sellers by State

-- SELECT
--     seller_state,
--     COUNT(*) AS sellers
-- FROM sellers
-- GROUP BY seller_state
-- ORDER BY sellers DESC;

-- 5. Revenue by Seller State

-- SELECT
--     s.seller_state,
--     ROUND(SUM(oi.price),2) AS revenue
-- FROM sellers s
-- JOIN order_items oi
-- ON s.seller_id=oi.seller_id
-- GROUP BY s.seller_state
-- ORDER BY revenue DESC;

-- 6. Average Freight Cost by Seller State

-- SELECT
--     s.seller_state,
--     ROUND(AVG(oi.freight_value),2) AS average_freight
-- FROM sellers s
-- JOIN order_items oi
-- ON s.seller_id=oi.seller_id
-- GROUP BY s.seller_state
-- ORDER BY average_freight DESC;

-- 7. Sellers with Best Customer Ratings

-- SELECT
--     oi.seller_id,
--     ROUND(AVG(r.review_score),2) AS avg_rating,
--     COUNT(DISTINCT oi.order_id) AS total_orders
-- FROM order_items oi
-- JOIN reviews r
-- ON oi.order_id=r.order_id
-- GROUP BY oi.seller_id
-- HAVING COUNT(DISTINCT oi.order_id)>=20
-- ORDER BY avg_rating DESC,total_orders DESC;

-- 8. Lowest Rated Sellers

-- SELECT
--     oi.seller_id,
--     ROUND(AVG(r.review_score),2) AS avg_rating,
--     COUNT(DISTINCT oi.order_id) AS total_orders
-- FROM order_items oi
-- JOIN reviews r
-- ON oi.order_id=r.order_id
-- GROUP BY oi.seller_id
-- HAVING COUNT(DISTINCT oi.order_id)>=20
-- ORDER BY avg_rating,total_orders DESC
-- LIMIT 20;

-- 9. Sellers Delivering Most Orders

-- SELECT
--     seller_id,
--     COUNT(*) AS delivered_orders
-- FROM order_items
-- GROUP BY seller_id
-- ORDER BY delivered_orders DESC
-- LIMIT 20;

-- 10. Average Products Sold per Seller

-- SELECT
-- ROUND(AVG(products_sold),2) AS average_products
-- FROM
-- (
-- SELECT
-- seller_id,
-- COUNT(*) AS products_sold
-- FROM order_items
-- GROUP BY seller_id
-- )t;

-- ==========================================================
-- REVENUE ANALYSIS
-- ==========================================================

-- 1. Monthly Revenue

-- SELECT
--     DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m') AS month,
--     ROUND(SUM(p.payment_value),2) AS revenue
-- FROM orders o
-- JOIN payments p
-- ON o.order_id=p.order_id
-- GROUP BY month
-- ORDER BY month;

-- 2. Monthly Orders

-- SELECT
--     DATE_FORMAT(order_purchase_timestamp,'%Y-%m') AS month,
--     COUNT(*) AS total_orders
-- FROM orders
-- GROUP BY month
-- ORDER BY month;

-- 3. Monthly AOV

-- SELECT
--     DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m') AS month,
--     ROUND(
--         SUM(p.payment_value)/
--         COUNT(DISTINCT o.order_id),2
--     ) AS average_order_value
-- FROM orders o
-- JOIN payments p
-- ON o.order_id=p.order_id
-- GROUP BY month
-- ORDER BY month;

-- 4. Revenue by Customer State

-- SELECT
--     c.customer_state,
--     ROUND(SUM(p.payment_value),2) AS revenue
-- FROM customers c
-- JOIN orders o
-- ON c.customer_id=o.customer_id
-- JOIN payments p
-- ON o.order_id=p.order_id
-- GROUP BY c.customer_state
-- ORDER BY revenue DESC;

-- 5. Top Revenue Cities

-- SELECT
--     c.customer_city,
--     ROUND(SUM(p.payment_value),2) AS revenue
-- FROM customers c
-- JOIN orders o
-- ON c.customer_id=o.customer_id
-- JOIN payments p
-- ON o.order_id=p.order_id
-- GROUP BY c.customer_city
-- ORDER BY revenue DESC
-- LIMIT 20;

-- 6. Highest Value Orders

-- SELECT
--     order_id,
--     ROUND(SUM(payment_value),2) AS order_value
-- FROM payments
-- GROUP BY order_id
-- ORDER BY order_value DESC
-- LIMIT 20;

-- 7. Revenue by Payment Type

-- SELECT
--     payment_type,
--     ROUND(SUM(payment_value),2) AS revenue
-- FROM payments
-- GROUP BY payment_type
-- ORDER BY revenue DESC;

-- 8. Average Installments

-- SELECT
--     ROUND(AVG(payment_installments),2) AS average_installments
-- FROM payments;

-- 9. Payment Method Distribution

-- SELECT
--     payment_type,
--     COUNT(*) AS transactions
-- FROM payments
-- GROUP BY payment_type
-- ORDER BY transactions DESC;

-- 10. Revenue Per Customer

-- SELECT
-- ROUND(
-- SUM(payment_value)/
-- COUNT(DISTINCT customer_id),2
-- ) AS revenue_per_customer
-- FROM payments p
-- JOIN orders o
-- ON p.order_id=o.order_id;

-- ==========================================================
-- DELIVERY & LOGISTICS ANALYSIS
-- ==========================================================

-- 1. Average Delivery Time

-- SELECT
-- ROUND(
-- AVG(
-- DATEDIFF(
-- order_delivered_customer_date,
-- order_purchase_timestamp
-- )
-- ),2) AS avg_delivery_days
-- FROM orders
-- WHERE order_delivered_customer_date IS NOT NULL;

-- 2. Estimated Delivery Time

-- SELECT
-- ROUND(
-- AVG(
-- DATEDIFF(
-- order_estimated_delivery_date,
-- order_purchase_timestamp
-- )
-- ),2) AS estimated_delivery_days
-- FROM orders;

-- 3. Delivery Delay

-- SELECT
-- ROUND(
-- AVG(
-- DATEDIFF(
-- order_delivered_customer_date,
-- order_estimated_delivery_date
-- )
-- ),2) AS avg_delay_days
-- FROM orders
-- WHERE order_delivered_customer_date IS NOT NULL;

-- 4. Late Deliveries

-- SELECT
-- COUNT(*) AS late_orders
-- FROM orders
-- WHERE order_delivered_customer_date >
-- order_estimated_delivery_date;

-- 5. On Time Deliveries

-- SELECT
-- COUNT(*) AS on_time_orders
-- FROM orders
-- WHERE order_delivered_customer_date <=
-- order_estimated_delivery_date;

-- 6. On Time %

-- SELECT

-- ROUND(

-- 100 *

-- SUM(

-- CASE

-- WHEN order_delivered_customer_date <=
-- order_estimated_delivery_date

-- THEN 1

-- ELSE 0

-- END

-- )

-- /

-- COUNT(*)

-- ,2)

-- AS on_time_percentage

-- FROM orders

-- WHERE order_delivered_customer_date IS NOT NULL;

-- 7. Delivery Time by State

-- SELECT

-- c.customer_state,

-- ROUND(

-- AVG(

-- DATEDIFF(

-- o.order_delivered_customer_date,

-- o.order_purchase_timestamp

-- )

-- ),2)

-- AS avg_delivery_days

-- FROM customers c

-- JOIN orders o

-- ON c.customer_id=o.customer_id

-- WHERE o.order_delivered_customer_date IS NOT NULL

-- GROUP BY c.customer_state

-- ORDER BY avg_delivery_days DESC;

-- 8. Fastest Delivery Cities

-- SELECT

-- c.customer_city,

-- ROUND(

-- AVG(

-- DATEDIFF(

-- o.order_delivered_customer_date,

-- o.order_purchase_timestamp

-- )

-- ),2)

-- AS delivery_days

-- FROM customers c

-- JOIN orders o

-- ON c.customer_id=o.customer_id

-- WHERE o.order_delivered_customer_date IS NOT NULL

-- GROUP BY c.customer_city

-- HAVING COUNT(*)>=100

-- ORDER BY delivery_days

-- LIMIT 20;

-- 9. Slowest Delivery Cities

-- SELECT

-- c.customer_city,

-- ROUND(

-- AVG(

-- DATEDIFF(

-- o.order_delivered_customer_date,

-- o.order_purchase_timestamp

-- )

-- ),2)

-- AS delivery_days

-- FROM customers c

-- JOIN orders o

-- ON c.customer_id=o.customer_id

-- WHERE o.order_delivered_customer_date IS NOT NULL

-- GROUP BY c.customer_city

-- HAVING COUNT(*)>=100

-- ORDER BY delivery_days DESC

-- LIMIT 20;

-- 10. Monthly Delivery Time

-- SELECT

-- DATE_FORMAT(

-- order_purchase_timestamp,

-- '%Y-%m'

-- ) AS month,

-- ROUND(

-- AVG(

-- DATEDIFF(

-- order_delivered_customer_date,

-- order_purchase_timestamp

-- )

-- ),2)

-- AS avg_delivery_days

-- FROM orders

-- WHERE order_delivered_customer_date IS NOT NULL

-- GROUP BY month

-- ORDER BY month;

-- ==========================================================
-- CUSTOMER REVIEW ANALYSIS
-- ==========================================================

-- 1. Review Score Distribution

-- SELECT
--     review_score,
--     COUNT(*) AS total_reviews
-- FROM reviews
-- GROUP BY review_score
-- ORDER BY review_score;

-- 2. Product Categories with Highest Ratings

-- SELECT
--     t.product_category_name_english,
--     ROUND(AVG(r.review_score),2) AS avg_rating,
--     COUNT(*) AS total_reviews
-- FROM reviews r
-- JOIN order_items oi
-- ON r.order_id = oi.order_id
-- JOIN products p
-- ON oi.product_id = p.product_id
-- JOIN translation t
-- ON p.product_category_name = t.product_category_name
-- GROUP BY t.product_category_name_english
-- HAVING COUNT(*) >= 100
-- ORDER BY avg_rating DESC;

-- 3. Lowest Rated Categories

-- SELECT
--     t.product_category_name_english,
--     ROUND(AVG(r.review_score),2) AS avg_rating,
--     COUNT(*) AS total_reviews
-- FROM reviews r
-- JOIN order_items oi
-- ON r.order_id = oi.order_id
-- JOIN products p
-- ON oi.product_id = p.product_id
-- JOIN translation t
-- ON p.product_category_name = t.product_category_name
-- GROUP BY t.product_category_name_english
-- HAVING COUNT(*) >= 100
-- ORDER BY avg_rating ASC;

-- 4. Review Score by State

-- SELECT
--     c.customer_state,
--     ROUND(AVG(r.review_score),2) AS average_rating
-- FROM customers c
-- JOIN orders o
-- ON c.customer_id = o.customer_id
-- JOIN reviews r
-- ON o.order_id = r.order_id
-- GROUP BY c.customer_state
-- ORDER BY average_rating DESC;

-- 5. Delivery Time vs Rating

-- SELECT
--     r.review_score,

--     ROUND(
--         AVG(
--             DATEDIFF(
--                 o.order_delivered_customer_date,
--                 o.order_purchase_timestamp
--             )
--         ),2) AS avg_delivery_days

-- FROM reviews r
-- JOIN orders o
-- ON r.order_id = o.order_id

-- WHERE o.order_delivered_customer_date IS NOT NULL

-- GROUP BY r.review_score
-- ORDER BY r.review_score;

-- 6. Monthly Average Rating

-- SELECT

-- DATE_FORMAT(
-- review_creation_date,
-- '%Y-%m'
-- ) AS month,

-- ROUND(
-- AVG(review_score),2
-- ) AS average_rating

-- FROM reviews

-- GROUP BY month

-- ORDER BY month;

-- 7. Five-Star Review Percentage

-- SELECT

-- ROUND(

-- 100 *

-- SUM(
-- CASE
-- WHEN review_score = 5
-- THEN 1
-- ELSE 0
-- END
-- )

-- /

-- COUNT(*)

-- ,2)

-- AS five_star_percentage

-- FROM reviews;

-- 8. One-Star Review Percentage

-- SELECT

-- ROUND(

-- 100 *

-- SUM(
-- CASE
-- WHEN review_score = 1
-- THEN 1
-- ELSE 0
-- END
-- )

-- /

-- COUNT(*)

-- ,2)

-- AS one_star_percentage

-- FROM reviews;

-- 9. Highest Rated Cities

-- SELECT

-- c.customer_city,

-- ROUND(
-- AVG(r.review_score),2
-- ) AS average_rating,

-- COUNT(*) AS reviews

-- FROM customers c

-- JOIN orders o
-- ON c.customer_id = o.customer_id

-- JOIN reviews r
-- ON o.order_id = r.order_id

-- GROUP BY c.customer_city

-- HAVING COUNT(*) >= 100

-- ORDER BY average_rating DESC

-- LIMIT 20;

-- 10. Lowest Rated Cities

-- SELECT

-- c.customer_city,

-- ROUND(
-- AVG(r.review_score),2
-- ) AS average_rating,

-- COUNT(*) AS reviews

-- FROM customers c

-- JOIN orders o
-- ON c.customer_id = o.customer_id

-- JOIN reviews r
-- ON o.order_id = r.order_id

-- GROUP BY c.customer_city

-- HAVING COUNT(*) >= 100

-- ORDER BY average_rating ASC

-- LIMIT 20;

-- 1. Revenue Ranking

-- WITH monthly_revenue AS
-- (
-- SELECT
-- DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m') AS month,
-- ROUND(SUM(p.payment_value),2) AS revenue
-- FROM orders o
-- JOIN payments p
-- ON o.order_id=p.order_id
-- GROUP BY month
-- )

-- SELECT
-- month,
-- revenue,
-- RANK() OVER(
-- ORDER BY revenue DESC
-- ) AS revenue_rank
-- FROM monthly_revenue;

-- 2. Running Revenue

-- WITH monthly_revenue AS
-- (
-- SELECT
-- DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m') AS month,
-- SUM(p.payment_value) revenue
-- FROM orders o
-- JOIN payments p
-- ON o.order_id=p.order_id
-- GROUP BY month
-- )

-- SELECT
-- month,
-- ROUND(revenue,2),

-- ROUND(
-- SUM(revenue)
-- OVER(
-- ORDER BY month
-- ),2)
-- AS running_revenue

-- FROM monthly_revenue;

-- 3. 3-Month Moving Average

-- WITH monthly_revenue AS
-- (
-- SELECT
-- DATE_FORMAT(order_purchase_timestamp,'%Y-%m') month,
-- SUM(payment_value) revenue
-- FROM orders o
-- JOIN payments p
-- ON o.order_id=p.order_id
-- GROUP BY month
-- )

-- SELECT

-- month,

-- ROUND(revenue,2),

-- ROUND(

-- AVG(revenue)

-- OVER(

-- ORDER BY month

-- ROWS BETWEEN 2 PRECEDING
-- AND CURRENT ROW

-- )

-- ,2)

-- AS moving_average

-- FROM monthly_revenue;

-- 4. Revenue Contribution

-- SELECT

-- seller_id,

-- ROUND(SUM(price),2) revenue,

-- ROUND(

-- 100*

-- SUM(price)

-- /

-- SUM(SUM(price))
-- OVER()

-- ,2)

-- AS contribution_percent

-- FROM order_items

-- GROUP BY seller_id

-- ORDER BY revenue DESC;

-- 5. Best Seller Per State

-- WITH seller_revenue AS
-- (
-- SELECT

-- s.seller_state,

-- s.seller_id,

-- SUM(oi.price) revenue

-- FROM sellers s

-- JOIN order_items oi

-- ON s.seller_id=oi.seller_id

-- GROUP BY
-- seller_state,
-- seller_id
-- )

-- SELECT *

-- FROM

-- (
-- SELECT

-- seller_state,

-- seller_id,

-- ROUND(revenue,2),

-- ROW_NUMBER()

-- OVER(

-- PARTITION BY seller_state

-- ORDER BY revenue DESC

-- )

-- AS rn

-- FROM seller_revenue

-- )t

-- WHERE rn=1;

-- 6. Top Categories Per Month

-- WITH category_sales AS
-- (
-- SELECT

-- DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m') month,

-- t.product_category_name_english category_name,

-- SUM(oi.price) revenue

-- FROM orders o

-- JOIN order_items oi

-- ON o.order_id=oi.order_id

-- JOIN products p

-- ON oi.product_id=p.product_id

-- JOIN translation t

-- ON p.product_category_name=t.product_category_name

-- GROUP BY
-- month,
-- category_name
-- )

-- SELECT *

-- FROM

-- (
-- SELECT

-- month,

-- category_name,

-- ROUND(revenue,2),

-- DENSE_RANK()

-- OVER(

-- PARTITION BY month

-- ORDER BY revenue DESC

-- )

-- AS ranking

-- FROM category_sales

-- )t

-- WHERE ranking<=3;

-- 7. Customer Lifetime Value

-- SELECT

-- c.customer_unique_id,

-- COUNT(DISTINCT o.order_id) total_orders,

-- ROUND(SUM(p.payment_value),2) lifetime_value,

-- ROUND(AVG(p.payment_value),2) avg_order_value

-- FROM customers c

-- JOIN orders o

-- ON c.customer_id=o.customer_id

-- JOIN payments p

-- ON o.order_id=p.order_id

-- GROUP BY c.customer_unique_id

-- ORDER BY lifetime_value DESC;

-- 8. Seller Quartiles

-- SELECT

-- seller_id,

-- ROUND(SUM(price),2) revenue,

-- NTILE(4)

-- OVER(

-- ORDER BY SUM(price)

-- )

-- AS revenue_quartile

-- FROM order_items

-- GROUP BY seller_id;

-- 9. Monthly Growth

-- WITH monthly_sales AS
-- (
-- SELECT

-- DATE_FORMAT(order_purchase_timestamp,'%Y-%m') month,

-- SUM(payment_value) revenue

-- FROM orders o

-- JOIN payments p

-- ON o.order_id=p.order_id

-- GROUP BY month
-- )

-- SELECT

-- month,

-- ROUND(revenue,2),

-- ROUND(

-- LAG(revenue)

-- OVER(

-- ORDER BY month

-- )

-- ,2)

-- AS previous_month,

-- ROUND(

-- 100*

-- (

-- revenue-

-- LAG(revenue)

-- OVER(
-- ORDER BY month
-- )

-- )

-- /

-- LAG(revenue)

-- OVER(
-- ORDER BY month
-- )

-- ,2)

-- AS growth_percentage

-- FROM monthly_sales;

-- 10. Customer Segmentation

-- SELECT

-- customer_unique_id,

-- lifetime_value,

-- CASE

-- WHEN lifetime_value>=1000 THEN 'VIP'

-- WHEN lifetime_value>=500 THEN 'Premium'

-- WHEN lifetime_value>=200 THEN 'Regular'

-- ELSE 'Low Value'

-- END

-- AS customer_segment

-- FROM

-- (

-- SELECT

-- c.customer_unique_id,

-- SUM(payment_value) lifetime_value

-- FROM customers c

-- JOIN orders o

-- ON c.customer_id=o.customer_id

-- JOIN payments p

-- ON o.order_id=p.order_id

-- GROUP BY c.customer_unique_id

-- )t;

-- USE retail_sales;

-- -- ==========================================================
-- -- VIEW 1 : EXECUTIVE DASHBOARD
-- -- ==========================================================

-- DROP VIEW IF EXISTS vw_executive_dashboard;

-- CREATE VIEW vw_executive_dashboard AS

-- SELECT
--     -- Total Orders
--     (SELECT COUNT(*) FROM orders) AS total_orders,

--     -- Total Customers
--     (SELECT COUNT(DISTINCT customer_id) FROM orders) AS total_customers,

--     -- Total Sellers
--     (SELECT COUNT(*) FROM sellers) AS total_sellers,

--     -- Total Revenue
--     (
--         SELECT ROUND(SUM(payment_value),2)
--         FROM payments
--     ) AS total_revenue,

--     -- Average Order Value
--     (
--         SELECT ROUND(
--             SUM(payment_value) /
--             COUNT(DISTINCT order_id)
--         ,2)
--         FROM payments
--     ) AS average_order_value,

--     -- Average Rating
--     (
--         SELECT ROUND(AVG(review_score),2)
--         FROM reviews
--     ) AS average_rating;

-- ==========================================================
-- VIEW 2 : MONTHLY SALES
-- ==========================================================

-- CREATE OR REPLACE VIEW vw_monthly_sales AS

-- SELECT

-- DATE_FORMAT(
-- o.order_purchase_timestamp,
-- '%Y-%m'
-- ) month,

-- COUNT(DISTINCT o.order_id) orders,

-- ROUND(
-- SUM(p.payment_value),2
-- ) revenue,

-- ROUND(
-- SUM(p.payment_value)
-- /COUNT(DISTINCT o.order_id)
-- ,2)
-- average_order_value

-- FROM orders o

-- JOIN payments p
-- ON o.order_id=p.order_id

-- GROUP BY month

-- ORDER BY month;

-- SELECT * FROM vw_monthly_sales;

-- ==========================================================
-- VIEW 3 : CUSTOMER DASHBOARD
-- ==========================================================

-- CREATE OR REPLACE VIEW vw_customer_dashboard AS

-- SELECT

-- c.customer_unique_id,

-- c.customer_city,

-- c.customer_state,

-- COUNT(DISTINCT o.order_id) total_orders,

-- ROUND(
-- SUM(p.payment_value),2
-- ) lifetime_value,

-- ROUND(
-- AVG(p.payment_value),2
-- ) avg_order_value

-- FROM customers c

-- JOIN orders o

-- ON c.customer_id=o.customer_id

-- JOIN payments p

-- ON o.order_id=p.order_id

-- GROUP BY

-- c.customer_unique_id,
-- c.customer_city,
-- c.customer_state;

-- ==========================================================
-- VIEW 4 : PRODUCT DASHBOARD
-- ==========================================================

-- CREATE OR REPLACE VIEW vw_product_dashboard AS

-- SELECT

-- oi.product_id,

-- t.product_category_name_english,

-- COUNT(*) total_sales,

-- ROUND(
-- SUM(oi.price),2
-- ) revenue,

-- ROUND(
-- AVG(oi.price),2
-- ) avg_price,

-- ROUND(
-- AVG(oi.freight_value),2
-- ) avg_freight

-- FROM order_items oi

-- JOIN products p

-- ON oi.product_id=p.product_id

-- JOIN translation t

-- ON p.product_category_name=t.product_category_name

-- GROUP BY

-- oi.product_id,
-- t.product_category_name_english;

-- ==========================================================
-- VIEW 5 : SELLER DASHBOARD
-- ==========================================================

-- CREATE OR REPLACE VIEW vw_seller_dashboard AS

-- SELECT

-- s.seller_id,

-- s.seller_city,

-- s.seller_state,

-- COUNT(DISTINCT oi.order_id) total_orders,

-- ROUND(
-- SUM(oi.price),2
-- ) revenue,

-- ROUND(
-- AVG(r.review_score),2
-- ) average_rating

-- FROM sellers s

-- JOIN order_items oi

-- ON s.seller_id=oi.seller_id

-- LEFT JOIN reviews r

-- ON oi.order_id=r.order_id

-- GROUP BY

-- s.seller_id,
-- s.seller_city,
-- s.seller_state;

-- ==========================================================
-- VIEW 6 : DELIVERY DASHBOARD
-- ==========================================================

-- CREATE OR REPLACE VIEW vw_delivery_dashboard AS

-- SELECT

-- o.order_id,

-- c.customer_city,

-- c.customer_state,

-- DATEDIFF(

-- o.order_delivered_customer_date,

-- o.order_purchase_timestamp

-- )

-- delivery_days,

-- DATEDIFF(

-- o.order_delivered_customer_date,

-- o.order_estimated_delivery_date

-- )

-- delay_days

-- FROM orders o

-- JOIN customers c

-- ON o.customer_id=c.customer_id

-- WHERE o.order_delivered_customer_date IS NOT NULL;

-- ==========================================================
-- VIEW 7 : REVIEW DASHBOARD
-- ==========================================================

-- CREATE OR REPLACE VIEW vw_review_dashboard AS

-- SELECT

-- r.review_score,

-- t.product_category_name_english,

-- c.customer_state,

-- COUNT(*) reviews

-- FROM reviews r

-- JOIN orders o

-- ON r.order_id=o.order_id

-- JOIN customers c

-- ON o.customer_id=c.customer_id

-- JOIN order_items oi

-- ON o.order_id=oi.order_id

-- JOIN products p

-- ON oi.product_id=p.product_id

-- JOIN translation t

-- ON p.product_category_name=t.product_category_name

-- GROUP BY

-- r.review_score,

-- t.product_category_name_english,

-- c.customer_state;

-- SHOW FULL TABLES
-- WHERE Table_type='VIEW';

-- SELECT * FROM vw_executive_dashboard;

SELECT * FROM vw_executive_dashboard;