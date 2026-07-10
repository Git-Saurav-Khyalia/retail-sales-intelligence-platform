USE retail_sales;


-- VIEW 1 : EXECUTIVE DASHBOARD


CREATE OR REPLACE VIEW vw_executive_dashboard AS

SELECT

COUNT(DISTINCT o.order_id) total_orders,

COUNT(DISTINCT o.customer_id) total_customers,

ROUND(SUM(p.payment_value),2) total_revenue,

ROUND(
SUM(p.payment_value)
/COUNT(DISTINCT o.order_id)
,2) average_order_value,

ROUND(AVG(r.review_score),2) average_rating

FROM orders o

JOIN payments p
ON o.order_id=p.order_id

LEFT JOIN reviews r
ON o.order_id=r.order_id;

SELECT * FROM vw_executive_dashboard;


-- VIEW 2 : MONTHLY SALES


CREATE OR REPLACE VIEW vw_monthly_sales AS

SELECT

DATE_FORMAT(
o.order_purchase_timestamp,
'%Y-%m'
) month,

COUNT(DISTINCT o.order_id) orders,

ROUND(
SUM(p.payment_value),2
) revenue,

ROUND(
SUM(p.payment_value)
/COUNT(DISTINCT o.order_id)
,2)
average_order_value

FROM orders o

JOIN payments p
ON o.order_id=p.order_id

GROUP BY month

ORDER BY month;

SELECT * FROM vw_monthly_sales;


-- VIEW 3 : CUSTOMER DASHBOARD


CREATE OR REPLACE VIEW vw_customer_dashboard AS

SELECT

c.customer_unique_id,

c.customer_city,

c.customer_state,

COUNT(DISTINCT o.order_id) total_orders,

ROUND(
SUM(p.payment_value),2
) lifetime_value,

ROUND(
AVG(p.payment_value),2
) avg_order_value

FROM customers c

JOIN orders o

ON c.customer_id=o.customer_id

JOIN payments p

ON o.order_id=p.order_id

GROUP BY

c.customer_unique_id,
c.customer_city,
c.customer_state;


-- VIEW 4 : PRODUCT DASHBOARD


CREATE OR REPLACE VIEW vw_product_dashboard AS

SELECT

oi.product_id,

t.product_category_name_english,

COUNT(*) total_sales,

ROUND(
SUM(oi.price),2
) revenue,

ROUND(
AVG(oi.price),2
) avg_price,

ROUND(
AVG(oi.freight_value),2
) avg_freight

FROM order_items oi

JOIN products p

ON oi.product_id=p.product_id

JOIN translation t

ON p.product_category_name=t.product_category_name

GROUP BY

oi.product_id,
t.product_category_name_english;


-- VIEW 5 : SELLER DASHBOARD


CREATE OR REPLACE VIEW vw_seller_dashboard AS

SELECT

s.seller_id,

s.seller_city,

s.seller_state,

COUNT(DISTINCT oi.order_id) total_orders,

ROUND(
SUM(oi.price),2
) revenue,

ROUND(
AVG(r.review_score),2
) average_rating

FROM sellers s

JOIN order_items oi

ON s.seller_id=oi.seller_id

LEFT JOIN reviews r

ON oi.order_id=r.order_id

GROUP BY

s.seller_id,
s.seller_city,
s.seller_state;


-- VIEW 6 : DELIVERY DASHBOARD


CREATE OR REPLACE VIEW vw_delivery_dashboard AS

SELECT

o.order_id,

c.customer_city,

c.customer_state,

DATEDIFF(

o.order_delivered_customer_date,

o.order_purchase_timestamp

)

delivery_days,

DATEDIFF(

o.order_delivered_customer_date,

o.order_estimated_delivery_date

)

delay_days

FROM orders o

JOIN customers c

ON o.customer_id=c.customer_id

WHERE o.order_delivered_customer_date IS NOT NULL;


-- VIEW 7 : REVIEW DASHBOARD


CREATE OR REPLACE VIEW vw_review_dashboard AS

SELECT

r.review_score,

t.product_category_name_english,

c.customer_state,

COUNT(*) reviews

FROM reviews r

JOIN orders o

ON r.order_id=o.order_id

JOIN customers c

ON o.customer_id=c.customer_id

JOIN order_items oi

ON o.order_id=oi.order_id

JOIN products p

ON oi.product_id=p.product_id

JOIN translation t

ON p.product_category_name=t.product_category_name

GROUP BY

r.review_score,

t.product_category_name_english,

c.customer_state;


SHOW FULL TABLES
WHERE Table_type='VIEW';