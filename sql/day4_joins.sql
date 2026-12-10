-- Day 4: Split bank data into 2 tables

-- Transactions table: one row per purchase
CREATE TABLE transactions AS
SELECT transaction_id, account_id, amount, transaction_date,
       transaction_type, location, channel, account_balance
FROM bank_transactions;

-- Customers table: one row per customer
-- DISTINCT ON keeps one row for each account_id
CREATE TABLE customers AS
SELECT DISTINCT ON (account_id)
       account_id, customer_age, customer_occupation
FROM bank_transactions
ORDER BY account_id;

-- Total spend by occupation
SELECT customer_occupation, SUM(amount) AS total_spend
FROM transactions
INNER JOIN customers
  ON transactions.account_id = customers.account_id
GROUP BY customer_occupation
ORDER BY total_spend DESC;

-- Average transaction by occupation and channel
SELECT customer_occupation, channel,
       ROUND(AVG(amount)::numeric, 2) AS avg_trans
FROM transactions
INNER JOIN customers
  ON transactions.account_id = customers.account_id
GROUP BY customer_occupation, channel
ORDER BY channel;