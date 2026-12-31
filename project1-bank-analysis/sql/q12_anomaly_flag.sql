-- Q12: Anomaly flag. Which transactions are more than 3x the customer's own average?

WITH with_avg AS (
    SELECT transaction_id,
           account_id,
           amount,
           channel,
           avg(amount) OVER (PARTITION BY account_id) AS customer_avg
    FROM bank_transactions
),
flagged AS (
    SELECT *,
           ROUND((amount/customer_avg)::numeric, 1) AS times_avg,
           CASE WHEN amount > (3 * customer_avg) THEN 'Review'
                ELSE 'Normal'
           END AS anomaly_flag
    FROM with_avg
)
SELECT *
FROM flagged
WHERE anomaly_flag= 'Review'
ORDER BY times_avg DESC;







