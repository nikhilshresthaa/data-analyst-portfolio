-- Q2: What is the total amount and number of transactions per month?
SELECT to_char(transaction_date, 'yyyy-mm') AS months,
	round(suM(amount)::NUMERIC,2) AS total_amount,
	count(*) AS total_transactions
FROM bank_transactions 
GROUP BY months
ORDER BY months 
