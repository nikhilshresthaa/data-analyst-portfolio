-- Q11: RFM segments. Who are our best customers, and who are we losing?

WITH base AS (
	SELECT account_id,
	           DATE_PART('day', (SELECT MAX(transaction_date) FROM bank_transactions) - Max(transaction_date)) AS recency_days,
	           count(*) AS frequency,
	           sum(amount) AS monetary
	    FROM bank_transactions
	    GROUP BY account_id
),
scores AS (
    SELECT *,
           NTILE(4) OVER (ORDER BY recency_days desc) AS r,
           NTILE(4) OVER (ORDER BY frequency) AS f,
           NTILE(4) OVER (ORDER BY monetary) AS m
    FROM base
),
segments AS (
    SELECT *,
           CASE
               WHEN ((r = 4) AND (f >= 3)) THEN 'Champions'
               WHEN ((r >= 3) AND (f >= 2)) THEN 'Loyal'
               WHEN (r = 1) THEN 'Lost'
               WHEN (r = 2) THEN 'At risk'
               ELSE 'New / Promising'
           END AS segment
    FROM scores
)
SELECT segment,
       count(*) AS customers,
       sum(monetary) AS total_spend,
       ROUND((100.0 *sum(monetary) /(SELECT sum(monetary) FROM segments))::NUMERIC, 1) AS pct_of_spend,
       ROUND(avg(recency_days)) AS avg_days
FROM segments
GROUP BY segment
ORDER BY total_spend DESC;