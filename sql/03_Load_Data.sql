USE retail_sales;

TRUNCATE TABLE reviews;

LOAD DATA LOCAL INFILE 'C:/Users/BIT/Downloads/RetailSalesPlatform/data/cleaned/reviews_clean.csv'
INTO TABLE reviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
review_id,
order_id,
review_score,
review_comment_title,
review_comment_message,
review_creation_date,
review_answer_timestamp
);