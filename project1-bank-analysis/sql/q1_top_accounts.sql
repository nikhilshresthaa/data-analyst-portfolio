-- Q1: Which 10 accounts have the highest total transaction amount?
SELECT account_id,
       COUNT(*) AS num_transactions,
       ROUND(SUM(amount)::numeric, 2) AS total_transaction_amount
FROM bank_transactions
GROUP BY account_id
ORDER BY total_transaction_amount DESC
LIMIT 10;
