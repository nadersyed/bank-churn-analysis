-- Bank customer churn: segmentation queries
-- Each query is named with a "-- name:" tag so the notebook can run them by name.

-- name: overall_churn
-- Baseline: how many customers left, and how much balance left with them?
SELECT
    COUNT(*)                                   AS customers,
    SUM(exited)                                AS churned,
    ROUND(100.0 * AVG(exited), 1)              AS churn_rate_pct,
    ROUND(SUM(CASE WHEN exited = 1 THEN balance END) / 1e6, 1) AS balance_lost_millions
FROM customers;

-- name: churn_by_geography
SELECT
    geography,
    COUNT(*)                          AS customers,
    ROUND(100.0 * AVG(exited), 1)     AS churn_rate_pct,
    ROUND(AVG(balance), 0)            AS avg_balance
FROM customers
GROUP BY geography
ORDER BY churn_rate_pct DESC;

-- name: churn_by_age_band
SELECT
    CASE
        WHEN age < 30 THEN '18-29'
        WHEN age < 40 THEN '30-39'
        WHEN age < 50 THEN '40-49'
        WHEN age < 60 THEN '50-59'
        ELSE '60+'
    END                               AS age_band,
    COUNT(*)                          AS customers,
    ROUND(100.0 * AVG(exited), 1)     AS churn_rate_pct
FROM customers
GROUP BY age_band
ORDER BY age_band;

-- name: churn_by_products
SELECT
    num_products,
    COUNT(*)                          AS customers,
    ROUND(100.0 * AVG(exited), 1)     AS churn_rate_pct
FROM customers
GROUP BY num_products
ORDER BY num_products;

-- name: churn_by_activity
SELECT
    CASE is_active_member WHEN 1 THEN 'Active' ELSE 'Inactive' END AS member_status,
    COUNT(*)                          AS customers,
    ROUND(100.0 * AVG(exited), 1)     AS churn_rate_pct
FROM customers
GROUP BY member_status;

-- name: high_risk_segment
-- Opportunity sizing: inactive customers aged 40-59 with a balance.
-- Who are they, how many churn, and how much money do they hold?
SELECT
    COUNT(*)                                        AS customers,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM customers), 1) AS pct_of_base,
    ROUND(100.0 * AVG(exited), 1)                   AS churn_rate_pct,
    ROUND(SUM(balance) / 1e6, 1)                    AS total_balance_millions,
    ROUND(SUM(CASE WHEN exited = 1 THEN balance END) / 1e6, 1) AS balance_lost_millions
FROM customers
WHERE is_active_member = 0
  AND age BETWEEN 40 AND 59
  AND balance > 0;

-- name: segment_matrix
-- Churn rate for every geography x activity combination, ranked
SELECT
    geography,
    CASE is_active_member WHEN 1 THEN 'Active' ELSE 'Inactive' END AS member_status,
    COUNT(*)                          AS customers,
    ROUND(100.0 * AVG(exited), 1)     AS churn_rate_pct
FROM customers
GROUP BY geography, member_status
ORDER BY churn_rate_pct DESC;
