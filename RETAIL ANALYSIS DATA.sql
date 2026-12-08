
-- =====================================================
-- PROJECT: RETAIL SALES ANALYSIS USING MYSQL
-- DATABASE: retail_sales_analysis
-- TABLE: retail_sales_dataset
-- DATASET: 1,000 RECORDS
-- =====================================================
-- SECTION 1: DATABASE SETUP
create database retail_sales_analysis;
use retail_sales_analysis;

-- SECTION 2: DATA EXPLORATION

-- 2.1 Check total records

SELECT COUNT(*) AS total_records
FROM retail_sales_dataset;
select count(*) as total_records from retail_sales_dataset;

-- 2.2 Understand table structure
describe retail_sales_dataset;

-- SECTION 3: DATA QUALITY ASSESSMENT

-- 3.1 Check missing values in key columns
select
count(*) as total_records,
count(transaction_id)as transaction_ids,
COUNT(customer_id) AS customer_ids,
    COUNT(category) AS categories,
    COUNT(item) AS items,
    COUNT(transaction_date) AS transaction_dates
FROM retail_sales_dataset;

-- 3.2 Check duplicate transactions

SELECT
    transaction_id,
    COUNT(*) AS occurrences
FROM retail_sales_dataset
GROUP BY transaction_id
HAVING COUNT(*) > 1;


select transaction_id ,count(*) as occurences from retail_sales_dataset group by transaction_id having count(*) >1;
SELECT
    MIN(STR_TO_DATE(transaction_date, '%Y-%m-%d')) AS first_transaction,
    MAX(STR_TO_DATE(transaction_date, '%Y-%m-%d')) AS last_transaction
FROM retail_sales_dataset;

-- SECTION 4: SALES PERFORMANCE ANALYSIS

-- 4.1 Calculate total revenue
SELECT
    SUM(total_spent) AS total_revenue
FROM retail_sales_dataset;
-- 4.2 Calculate average transaction value
select AVG(total_spent) as average_transaction_value from retail_sales_dataset;
-- 4.3 Revenue by product category
SELECT
    category,
    SUM(total_spent) AS category_revenue
FROM retail_sales_dataset
GROUP BY category
ORDER BY category_revenue DESC;
-- 4.4 Revenue by payment method
SELECT
    payment_method,
    SUM(total_spent) AS total_revenue,
    COUNT(*) AS total_transactions
FROM retail_sales_dataset
GROUP BY payment_method
ORDER BY total_revenue DESC;
-- SECTION 5: CUSTOMER ANALYSIS

-- 5.1 Top 10 customers by spending

SELECT
    customer_id,
    COUNT(*) AS total_transactions,
    SUM(total_spent) AS total_customer_spending
FROM retail_sales_dataset
GROUP BY customer_id
ORDER BY total_customer_spending DESC
LIMIT 10;
select transaction_date from retail_sales_dataset limit 5;

-- =============================================
-- ANALYSIS 6: MONTHLY SALES TREND
-- Business Question: How does revenue vary
-- across different months?
-- =============================================

SELECT
    YEAR(STR_TO_DATE(transaction_date, '%Y-%m-%d')) AS sales_year,
    MONTH(STR_TO_DATE(transaction_date, '%Y-%m-%d')) AS sales_month,
    SUM(total_spent) AS monthly_revenue,
    COUNT(*) AS total_transactions
FROM retail_sales_dataset
GROUP BY
    sales_year,
    sales_month
ORDER BY
    sales_year,
    sales_month;

-- ANALYSIS 6B: MONTHLY SALES WITH MONTH NAMES

SELECT
    DATE_FORMAT(
        STR_TO_DATE(transaction_date, '%Y-%m-%d'),
        '%Y-%M'
    ) AS sales_month,
    SUM(total_spent) AS monthly_revenue,
    COUNT(*) AS total_transactions
FROM retail_sales_dataset
GROUP BY sales_month
ORDER BY sales_month;
SELECT
    DATE_FORMAT(
        STR_TO_DATE(transaction_date, '%Y-%m-%d'),
        '%Y-%M'
    ) AS sales_month,
    SUM(total_spent) AS monthly_revenue
FROM retail_sales_dataset
GROUP BY sales_month
ORDER BY monthly_revenue DESC;

SELECT
    DATE_FORMAT(
        STR_TO_DATE(transaction_date, '%Y-%m-%d'),
        '%Y-%M'
    ) AS sales_month,
    SUM(total_spent) AS monthly_revenue
FROM retail_sales_dataset
GROUP BY sales_month
ORDER BY monthly_revenue ASC
LIMIT 1;

-- =============================================
-- ANALYSIS 7: REVENUE BY LOCATION
-- =============================================

SELECT
    location,
    SUM(total_spent) AS total_revenue,
    COUNT(*) AS total_transactions
FROM retail_sales_dataset
GROUP BY location
ORDER BY total_revenue DESC;

-- =============================================
-- ANALYSIS 8: TOP 10 PRODUCTS BY REVENUE
-- =============================================

SELECT
    item,
    SUM(quantity) AS units_sold,
    SUM(total_spent) AS total_revenue,
    COUNT(*) AS total_transactions
FROM retail_sales_dataset
GROUP BY item
ORDER BY total_revenue DESC
LIMIT 10;

-- =============================================
-- ANALYSIS 9: DISCOUNT ANALYSIS
-- =============================================

SELECT
    discount_applied,
    COUNT(*) AS total_transactions,
    SUM(total_spent) AS total_revenue,
    AVG(total_spent) AS average_spending
FROM retail_sales_dataset
GROUP BY discount_applied
ORDER BY total_revenue DESC;

-- =============================================
-- ANALYSIS 10: CATEGORY-WISE QUANTITY SOLD
-- =============================================

SELECT
    category,
    SUM(quantity) AS total_units_sold,
    SUM(total_spent) AS total_revenue,
    AVG(price_per_unit) AS average_unit_price
FROM retail_sales_dataset
GROUP BY category
ORDER BY total_units_sold DESC;

-- =============================================
-- ANALYSIS 11: AVERAGE SPENDING BY LOCATION
-- =============================================

SELECT
    location,
    COUNT(*) AS total_transactions,
    SUM(total_spent) AS total_revenue,
    AVG(total_spent) AS average_transaction_value
FROM retail_sales_dataset
GROUP BY location
ORDER BY average_transaction_value DESC;

-- =============================================
-- ANALYSIS 12: PAYMENT METHOD BY LOCATION
-- =============================================

SELECT
    location,
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(total_spent) AS total_revenue
FROM retail_sales_dataset
GROUP BY
    location,
    payment_method
ORDER BY
    location,
    total_transactions DESC;
    
-- =============================================
-- ANALYSIS 13: DISCOUNT USAGE BY CATEGORY
-- =============================================

SELECT
    category,
    discount_applied,
    COUNT(*) AS total_transactions,
    SUM(total_spent) AS total_revenue
FROM retail_sales_dataset
GROUP BY
    category,
    discount_applied
ORDER BY
    category,
    total_transactions DESC;
-- =============================================
-- ANALYSIS 14: CUSTOMER SEGMENTATION
-- =============================================

SELECT
    customer_id,
    COUNT(*) AS total_transactions,
    SUM(total_spent) AS total_spending,

    CASE
        WHEN SUM(total_spent) >= 5000 THEN 'High Value'
        WHEN SUM(total_spent) >= 2500 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment

FROM retail_sales_dataset

GROUP BY customer_id

ORDER BY total_spending DESC;

-- =============================================
-- ANALYSIS 14: CUSTOMER SEGMENTATION
-- =============================================

SELECT
    customer_id,
    COUNT(*) AS total_transactions,
    SUM(total_spent) AS total_spending,

    CASE
        WHEN SUM(total_spent) >= 5000 THEN 'High Value'
        WHEN SUM(total_spent) >= 2500 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment

FROM retail_sales_dataset

GROUP BY customer_id

ORDER BY total_spending DESC;

-- =============================================
-- ANALYSIS 15: CATEGORY REVENUE CONTRIBUTION
-- =============================================

SELECT
    category,
    SUM(total_spent) AS category_revenue,

    ROUND(
        SUM(total_spent) * 100 /
        (SELECT SUM(total_spent)
         FROM retail_sales_dataset),
        2
    ) AS revenue_percentage

FROM retail_sales_dataset

GROUP BY category

ORDER BY revenue_percentage DESC;

-- =============================================
-- ADVANCED SQL 1: COMMON TABLE EXPRESSION
-- =============================================

WITH category_sales AS
(
    SELECT
        category,
        SUM(total_spent) AS total_revenue
    FROM retail_sales_dataset
    GROUP BY category
)

SELECT
    category,
    total_revenue
FROM category_sales
ORDER BY total_revenue DESC
LIMIT 5;

-- ADVANCED SQL 2: CTE CUSTOMER ANALYSIS

WITH customer_sales AS
(
    SELECT
        customer_id,
        COUNT(*) AS total_transactions,
        SUM(total_spent) AS total_spending
    FROM retail_sales_dataset
    GROUP BY customer_id
)

SELECT
    customer_id,
    total_transactions,
    total_spending
FROM customer_sales
WHERE total_spending > 5000
ORDER BY total_spending DESC;

-- ADVANCED SQL 3: SUBQUERY

SELECT
    transaction_id,
    customer_id,
    category,
    total_spent
FROM retail_sales_dataset
WHERE total_spent >
(
    SELECT AVG(total_spent)
    FROM retail_sales_dataset
)
ORDER BY total_spent DESC;

-- ADVANCED SQL 4: CORRELATED SUBQUERY

SELECT
    t.transaction_id,
    t.customer_id,
    t.category,
    t.total_spent
FROM retail_sales_dataset t
WHERE t.total_spent >
(
    SELECT AVG(t2.total_spent)
    FROM retail_sales_dataset t2
    WHERE t2.category = t.category
)
ORDER BY
    t.category,
    t.total_spent DESC;
    
-- ADVANCED SQL 5: ROW_NUMBER()

SELECT
    category,
    item,
    SUM(total_spent) AS total_revenue,

    ROW_NUMBER() OVER (
        PARTITION BY category
        ORDER BY SUM(total_spent) DESC
    ) AS product_rank

FROM retail_sales_dataset

GROUP BY category, item;

-- ADVANCED SQL 6: RANK()

SELECT
    category,
    item,
    SUM(total_spent) AS total_revenue,

    RANK() OVER (
        PARTITION BY category
        ORDER BY SUM(total_spent) DESC
    ) AS product_rank

FROM retail_sales_dataset

GROUP BY category, item;

-- ADVANCED SQL 7: DENSE_RANK()

SELECT
    category,
    item,
    SUM(total_spent) AS total_revenue,

    DENSE_RANK() OVER (
        PARTITION BY category
        ORDER BY SUM(total_spent) DESC
    ) AS product_rank

FROM retail_sales_dataset

GROUP BY category, item;







