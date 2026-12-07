--1.DATA QUALITY EXPLORATION

-- Row count
SELECT COUNT(*) AS total_rows FROM churn_customer;

-- Column data types


-- Check for nulls across all key columns
SELECT
  COUNT(*) FILTER (WHERE customer_id IS NULL)          AS null_customer_id,
  COUNT(*) FILTER (WHERE "attrition_flag" IS NULL)     AS null_attrition,
  COUNT(*) FILTER (WHERE "customer_age" IS NULL)       AS null_age,
  COUNT(*) FILTER (WHERE gender IS NULL)               AS null_gender,
  COUNT(*) FILTER (WHERE "credit_limit" IS NULL)       AS null_credit_limit
FROM churn_customer;

-- Check duplicates on customer_id
SELECT customer_id, COUNT(*) AS occurrences
FROM churn_customer
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Min / max / avg of numeric columns
SELECT
  MIN("customer_age")        AS min_age,
  MAX("customer_age")        AS max_age,
  ROUND(AVG("customer_age"),2) AS avg_age,
  MIN("credit_limit")        AS min_credit,
  MAX("credit_limit")        AS max_credit,
  ROUND(AVG("credit_limit"),2) AS avg_credit
FROM churn_customer;


--2. ATTRITION KPI's

-- Overall attrition rate
SELECT
  COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') AS attrited,
  COUNT(*) FILTER (WHERE "attrition_flag" = 'existing customer') AS existing,
  ROUND(100.0 * COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') / COUNT(*), 2) AS attrition_rate_pct
FROM churn_customer;

-- Attrition by gender
SELECT gender,
       COUNT(*) AS total,
       COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') AS attrited,
       ROUND(100.0 * COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') / COUNT(*), 2) AS attrition_pct
FROM churn_customer
GROUP BY gender
ORDER BY attrition_pct DESC;

-- Attrition by income category
SELECT "income_category",
       COUNT(*) AS total,
       COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') AS attrited,
       ROUND(100.0 * COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') / COUNT(*), 2) AS attrition_pct
FROM churn_customer
GROUP BY "income_category"
ORDER BY attrition_pct DESC;

-- Attrition by card category
SELECT "card_category",
       COUNT(*) AS total,
       COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') AS attrited,
       ROUND(100.0 * COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') / COUNT(*), 2) AS attrition_pct
FROM churn_customer
GROUP BY "card_category"
ORDER BY attrition_pct DESC;

-- Attrition by education level
SELECT "education_level",
       COUNT(*) AS total,
       COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') AS attrited,
       ROUND(100.0 * COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') / COUNT(*), 2) AS attrition_pct
FROM churn_customer
GROUP BY "education_level"
ORDER BY attrition_pct DESC;

--3. BEHAVIOUR COMPARISON ( ATTRITED Vs EXISTING)

-- Average behaviour metrics by attrition group
SELECT "attrition_flag",
       ROUND(AVG(months_inactive), 2)               AS avg_inactive_months,
       ROUND(AVG(total_transaction_count), 2)        AS avg_transactions,
       ROUND(AVG(total_transaction_amount), 2)       AS avg_transaction_amount,
       ROUND(AVG("credit_limit"), 2)                 AS avg_credit_limit,
       ROUND(AVG("total_revolving_bal"), 2)          AS avg_revolving_bal,
       ROUND(AVG("avg_utilization_ratio"), 4)        AS avg_utilization
FROM churn_customer
GROUP BY "attrition_flag";

--4. SEGMENTATION/ BUCKETING

-- Age bands and their attrition
SELECT
  CASE
    WHEN "customer_age" < 30 THEN 'Under 30'
    WHEN "customer_age" BETWEEN 30 AND 39 THEN '30-39'
    WHEN "customer_age" BETWEEN 40 AND 49 THEN '40-49'
    WHEN "customer_age" BETWEEN 50 AND 59 THEN '50-59'
    ELSE '60+'
  END AS age_band,
  COUNT(*) AS total,
  COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') AS attrited,
  ROUND(100.0 * COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') / COUNT(*), 2) AS attrition_pct
FROM churn_customer
GROUP BY age_band
ORDER BY age_band;

-- Inactivity buckets
SELECT
  CASE
    WHEN months_inactive = 0 THEN '0 months'
    WHEN months_inactive BETWEEN 1 AND 2 THEN '1-2 months'
    WHEN months_inactive BETWEEN 3 AND 4 THEN '3-4 months'
    ELSE '5+ months'
  END AS inactivity_band,
  COUNT(*) AS total,
  COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') AS attrited,
  ROUND(100.0 * COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') / COUNT(*), 2) AS attrition_pct
FROM churn_customer
GROUP BY inactivity_band
ORDER BY inactivity_band;

-- Transaction-count quartiles vs attrition
SELECT
  CASE
    WHEN total_transaction_count < 40 THEN 'Low (<40)'
    WHEN total_transaction_count BETWEEN 40 AND 60 THEN 'Medium (40-60)'
    WHEN total_transaction_count BETWEEN 61 AND 80 THEN 'High (61-80)'
    ELSE 'Very High (80+)'
  END AS txn_band,
  COUNT(*) AS total,
  COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') AS attrited,
  ROUND(100.0 * COUNT(*) FILTER (WHERE "attrition_flag" = 'attrited customer') / COUNT(*), 2) AS attrition_pct
FROM churn_customer
GROUP BY txn_band
ORDER BY txn_band;

--5. HIGH RISK CUSTOMER IDENTIFICATION

-- Customers at high risk: high inactivity + low transactions
SELECT customer_id, "attrition_flag", "customer_age", months_inactive, total_transaction_count
FROM churn_customer
WHERE months_inactive >= 3
  AND total_transaction_count < 40
ORDER BY months_inactive DESC, total_transaction_count ASC
LIMIT 20;


--6. VIEWS 

CREATE OR REPLACE VIEW vw_attrition_summary AS
SELECT "attrition_flag",
       COUNT(*) AS total,
       ROUND(AVG(months_inactive), 2)         AS avg_inactive_months,
       ROUND(AVG(total_transaction_count), 2) AS avg_transactions,
       ROUND(AVG("credit_limit"), 2)          AS avg_credit_limit
FROM churn_customer
GROUP BY "attrition_flag";

-- Query it
SELECT * FROM vw_attrition_summary;

--7. COMMON TABLE EXPRESSIONS
WITH customer_summary AS (
    SELECT
        attrition_flag,
        COUNT(*) AS total_customers,
        ROUND(AVG(total_transaction_amount), 2) AS avg_amount
    FROM churn_customer
    GROUP BY attrition_flag
)
SELECT *
FROM customer_summary;

--8. CREATING POWER BI VIEW 

CREATE VIEW churn_dashboard_view AS
SELECT
    customer_id,
    customer_age,
    gender,
    income_category,
    card_category,
    months_inactive,
    total_transaction_amount,
    total_transaction_count,
    attrition_flag,
    CASE
        WHEN customer_age < 30 THEN 'Under 30'
        WHEN customer_age < 40 THEN '30-39'
        WHEN customer_age < 50 THEN '40-49'
        WHEN customer_age < 60 THEN '50-59'
        ELSE '60+'
    END AS age_group
FROM churn_customer;
