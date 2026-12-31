-- Q13: Churn rate. What % of customers left, and how much spending left with them?

WITH customers AS (
    SELECT account_id,
           Max(transaction_date) AS last_date,
           sum(amount) AS total_spend,
           CASE WHEN (SELECT MAX(transaction_date) FROM bank_transactions) -  Max(transaction_date) > INTERVAL '90 days' THEN 'Churned'
                ELSE 'Active'
           END AS status
    FROM bank_transactions
    GROUP BY account_id
)
SELECT count(*) AS total_customers,
       SUM(CASE WHEN status = 'Churned' THEN 1 ELSE 0 END) AS churned_customers,
       ROUND(100.0 * SUM(CASE WHEN status = 'Churned' THEN 1 ELSE 0 END) / count(*), 1) AS churn_rate,
       SUM(CASE WHEN status = 'Churned' THEN total_spend ELSE 0 END) AS lost_spend,
       ROUND((100.0 * SUM(CASE WHEN status = 'Churned' THEN total_spend ELSE 0 END) / sum(total_spend))::numeric, 1) AS pct_spend_lost
FROM customers;

