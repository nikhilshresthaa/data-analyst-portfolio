  -- Q10: Accounts inactive for more than 90 days (possible churn)
WITH last_tx AS (
    SELECT account_id,
           MAX(transaction_date) AS last_date
    FROM bank_transactions
    GROUP BY account_id
)
SELECT account_id,
       last_date,
       DATE_PART('day', (SELECT MAX(transaction_date) FROM bank_transactions) - last_date) AS days_inactive
FROM last_tx
WHERE (SELECT MAX(transaction_date) FROM bank_transactions) - last_date > INTERVAL '90 days'
ORDER BY days_inactive DESC;