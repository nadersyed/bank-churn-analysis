-- Customer table for the bank churn analysis
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id       INTEGER PRIMARY KEY,
    surname           TEXT,
    credit_score      INTEGER,
    geography         TEXT,      -- France, Germany, Spain
    gender            TEXT,
    age               INTEGER,
    tenure_years      INTEGER,   -- years as a customer
    balance           REAL,      -- account balance
    num_products      INTEGER,   -- number of bank products held
    has_credit_card   INTEGER,   -- 1 = yes
    is_active_member  INTEGER,   -- 1 = active
    estimated_salary  REAL,
    exited            INTEGER    -- 1 = customer churned
);
