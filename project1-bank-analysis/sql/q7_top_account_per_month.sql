WITH monthly AS (
  SELECT DATE_TRUNC('month', transaction_date) AS month,
         account_id,
         SUM(amount::numeric) AS total_spend
  FROM bank_transactions
  GROUP BY DATE_TRUNC('month', transaction_date), account_id
),
ranked AS (
  SELECT month, account_id, total_spend,
         RANK() OVER (PARTITION BY month           -- ONLY month here
                      ORDER BY total_spend DESC) AS rnk
  FROM monthly
)
SELECT * FROM ranked
WHERE rnk = 1
ORDER BY month;