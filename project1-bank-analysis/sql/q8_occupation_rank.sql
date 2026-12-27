-- Q8: How do occupations rank by total amount each month?

WITH monthly AS (
  SELECT DATE_TRUNC('month', transaction_date) AS month,
         customer_occupation,
         SUM(amount::numeric) AS total_spend
  FROM bank_transactions
  GROUP BY DATE_TRUNC('month', transaction_date), customer_occupation
),
ranked AS (
  SELECT month, customer_occupation, total_spend,
         RANK() OVER (PARTITION BY month
                      ORDER BY total_spend DESC) AS rnk
  FROM monthly
)
SELECT month, customer_occupation, total_spend, rnk
FROM ranked
ORDER BY month, rnk;