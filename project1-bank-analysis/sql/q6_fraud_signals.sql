-- =====================================================
-- Q6: Fraud signals: how many transactions had more than 1 login attempt, by channel and occupation?
-- =====================================================

SELECT channel, customer_occupation, count(*) AS total_count,
	SUM(CASE WHEN login_attempts > 1 THEN 1
			 ELSE 0
	END) AS multi_login_tx,
	round(SUM(CASE WHEN login_attempts > 1 THEN 1
			 ELSE 0
	END) * 100.0 / count(*), 2) || '%' AS percent
FROM bank_transactions
GROUP BY channel, customer_occupation
ORDER BY SUM(CASE WHEN login_attempts > 1 THEN 1 ELSE 0 END) * 100.0 / count(*) DESC;

