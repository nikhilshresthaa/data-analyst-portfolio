
-- Q4: Total amount by channel, with % of the grand total (cast before summing)
SELECT
    channel,
    COUNT(*) AS txn_count,
    ROUND(SUM(amount::numeric), 2) AS total_amount,
    ROUND(100.0 * SUM(amount::numeric) / SUM(SUM(amount::numeric)) OVER (), 2) AS pct_of_total
FROM bank_transactions
GROUP BY channel
ORDER BY total_amount DESC;