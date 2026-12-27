-- Q9: How does total amount change from one month to the next?
WITH monthly AS (
    SELECT DATE_TRUNC('month', transaction_date) AS month,
           SUM(amount::numeric)      AS spend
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