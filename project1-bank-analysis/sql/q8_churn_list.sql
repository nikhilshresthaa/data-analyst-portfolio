WITH latest AS (
  SELECT account_id, transaction_date,
         ROW_NUMBER() OVER (PARTITION BY account_id
                            ORDER BY transaction_date desc) AS rn
  FROM bank_transactions
)
SELECT account_id,
       transaction_date AS last_transaction
FROM latest
WHERE rn = 1
  AND transaction_date < (SELECT MAX(transaction_date) FROM bank_transactions)
                         - INTERVAL '90 days'
ORDER BY last_transaction;
