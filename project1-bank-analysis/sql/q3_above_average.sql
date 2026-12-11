-- Q3: Which accounts spend more than the average account?
SELECT account_id,
       ROUND(SUM(amount)::numeric, 2) AS total_amount
FROM bank_transactions
GROUP BY account_id
HAVING SUM(amount) > (
    SELECT AVG(total)
    FROM (
        SELECT account_id, SUM(amount) AS total
        FROM bank_transactions
        GROUP BY account_id
    ) AS t
)
ORDER BY total_amount DESC;