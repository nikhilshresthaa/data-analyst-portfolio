-- Q9: Monthly spend, change vs last month, and running total
WITH monthly AS (
    SELECT DATE_TRUNC('month', transaction_date) AS month,
           SUM(transaction_amount::numeric)      AS spend
    FROM bank_transactions
    GROUP BY 1
)
SELECT month,
       spend,
       LAG(spend) OVER (ORDER BY month)          AS last_month,
       spend - LAG(spend) OVER (ORDER BY month)  AS change,
       SUM(spend) OVER (ORDER BY month)          AS running_total
FROM monthly
ORDER BY month;