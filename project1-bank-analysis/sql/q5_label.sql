-- Q5: Label each account High / Medium / Low by total amount

WITH labels AS (
	SELECT account_id, sum(amount::numeric) AS total
	FROM bank_transactions
	GROUP BY account_id
)
SELECT account_id, total, 
	CASE 
		WHEN total > 1.5 * (SELECT avg(total) FROM labels)  THEN 'High'
		WHEN total >= 0.5 * (SELECT avg(total) FROM labels)  THEN 'Medium'
		ELSE 'Low'
	END AS account_level
FROM labels
ORDER BY total DESC

