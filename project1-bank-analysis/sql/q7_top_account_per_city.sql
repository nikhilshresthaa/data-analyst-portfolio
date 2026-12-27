-- Q7: Which account has the highest total amount in each city?
WITH highest AS (
  SELECT location,
         account_id,
         SUM(amount::numeric) AS total_spend
  FROM bank_transactions
  GROUP BY location, account_id
),
ranked AS (
  SELECT location, account_id, total_spend,
         RANK() OVER (PARTITION BY location         
                      ORDER BY total_spend DESC) AS rnk
  FROM highest
)
SELECT location, account_id, total_spend FROM ranked
WHERE rnk = 1
ORDER BY total_spend desc;

	