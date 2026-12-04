# Bank Customer Churn Analysis (SQL + Python)

About 1 in 5 customers left this bank, taking €186M in balances with them. This project finds who is leaving and why, then sizes the best retention target.

**Headline:** Inactive customers aged 40-59 who hold a balance are **12% of customers but 40% of all balance lost** (€75M). A retention campaign that prevents even 20% of their churn would keep about **€15M**.

![Churn by age](charts/churn_by_age.png)

## Key findings

| Finding | Evidence | Recommendation |
| --- | --- | --- |
| Mid-career customers are the core risk | 50-59: 56.0% churn vs 20.4% average | Proactive outreach to customers 40+, e.g. retirement and investment planning |
| Disengagement comes before leaving | Inactive: 26.9% vs active: 14.3% | Flag customers who go inactive and trigger a check-in |
| One product is fragile; two is sticky | 1 product: 27.7%; 2 products: 7.6% | Cross-sell a second product to single-product customers |
| Germany is a separate problem | 32.4% churn, ~2x the average balance | Investigate pricing and competition in Germany |

A random forest model (test AUC 0.88) confirms that **age, number of products and balance** are the strongest predictors of churn.

![Feature importance](charts/feature_importance.png)

## How it works

1. `sql/01_schema.sql` defines the `customers` table
2. `load_db.py` loads the CSV into a SQLite database and checks for duplicates
3. `sql/02_analysis.sql` holds the segmentation queries (churn by age, country, engagement, product count, and the high-risk segment)
4. `churn_analysis.ipynb` runs those queries, charts the results, trains the model and sizes the opportunity

## Run it

```bash
pip install -r requirements.txt
python load_db.py
jupyter notebook churn_analysis.ipynb
```

## Data

Public "Churn Modelling" dataset: 10,000 customers of a European bank (France, Germany, Spain), with credit score, age, tenure, balance, products held, activity status and whether the customer left.

## Limitations

This is a single snapshot with no dates, so it shows who churned, not when or why. Scenario figures are estimates; a real test would run a campaign on part of the segment and compare it to a control group.

## Tools

SQL (SQLite) · Python · pandas · scikit-learn · matplotlib · Jupyter
