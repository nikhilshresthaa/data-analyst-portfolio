-- Q1: First 20 transactions
SELECT * 
FROM bank_transactions 
LIMIT 20;

-- Q2: Only ID, amount and type
SELECT transaction_id, amount, transaction_type 
FROM bank_transactions;

-- Q3: Show all transactions where amount is more than 1000
select *
from bank_transactions 
where amount > 1000;

-- Q4: Show all transactions where transaction_type is 'Debit'
select *
from bank_transactions 
where transaction_type ='Debit';


-- Q5: Show all transactions where channel is 'ATM'
select *
from bank_transactions 
where channel ='ATM';

-- Q6: Show all transactions where customer_occupation is 'Student' and amount is more than 500
select *
from bank_transactions 
where customer_occupation ='Student' and amount > 500;

-- Q7: Show the 10 transactions with the biggest amount, biggest first
select *
from bank_transactions 
order by amount desc
limit 10;

-- Q8: Show the different location values (no repeats), sorted A to Z
select distinct location 
from bank_transactions 
order by location asc;

-- Q9: Show all transactions where login_attempts is more than 1
select *
from bank_transactions 
where login_attempts > 1;

-- Q10: Show all transactions where channel is 'Online' and customer_age is 60 or more,
--      sorted by amount smallest first
select *
from bank_transactions 
where customer_age >= 60 and channel ='Online'
order by amount asc;

-- Bonus 1: Count how many transactions have channel = 'ATM'
select count(*)
from bank_transactions
where channel ='ATM';

-- Bonus 2: Count how many transactions have channel = 'Online'
select count(*)
from bank_transactions
where channel ='Online';


-- Bonus 3: Count how many transactions have channel = 'Branch'
select count(*)
from bank_transactions
where channel ='Branch';

-- Check: the 3 numbers should add up to 2512


