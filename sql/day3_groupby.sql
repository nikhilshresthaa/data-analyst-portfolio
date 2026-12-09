-- Q1: Transactions and total amount per channel
SELECT channel,
       COUNT(*) AS n_txn,
       ROUND(SUM(amount)::numeric, 2) AS total_amount
FROM bank_transactions
GROUP BY channel
ORDER BY total_amount DESC;

-- Q2: Average amount per occupation
SELECT customer_occupation,
       ROUND(AVG(amount)::numeric, 2) AS avg_amount
FROM bank_transactions
GROUP BY customer_occupation
ORDER BY avg_amount DESC;

-- Q3: Transactions and total amount per month (all months)
SELECT TO_CHAR(DATE_TRUNC('month', transaction_date::timestamp), 'YYYY-MM') AS month,
       COUNT(*) AS n_txn,
       ROUND(SUM(amount)::numeric, 2) AS total_amount
FROM bank_transactions
GROUP BY month
ORDER BY month;

-- Q4: Accounts with more than 5 transactions
SELECT account_id,
       COUNT(*) AS n_txn,
       ROUND(SUM(amount)::numeric, 2) AS total_amount,
       ROUND(AVG(amount)::numeric, 2) AS avg_amount
FROM bank_transactions
GROUP BY account_id
HAVING COUNT(*) > 5
ORDER BY n_txn DESC;

-- Q5: Top 5 locations by total amount
SELECT location,
       COUNT(*) AS n_txn,
       ROUND(SUM(amount)::numeric, 2) AS total_amount,
       ROUND(AVG(amount)::numeric, 2) AS avg_amount
FROM bank_transactions
GROUP BY location
ORDER BY n_txn DESC
LIMIT 5;