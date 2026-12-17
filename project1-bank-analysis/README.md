# Bank Customer Analysis (SQL + Python)

## Problem
A bank wants to understand how customers use their accounts, who its most
valuable customers are, which transactions look suspicious, and who may be leaving.

## Data
Kaggle bank transactions dataset: 2512 transactions,	2023-01-02 to	2024-01-01.
Tables: bank_transactions, customers (see schema.md).

## Tools
PostgreSQL, DBeaver, Python (pandas, matplotlib), GitHub

## Business questions
1. Which 10 accounts have the highest total transaction amount?
2. What is the total amount and number of transactions per month?
3. Which accounts spend more than the average account?
4. How is the total amount split by channel (ATM, Online, Branch)?
5. Label each account High / Medium / Low by total amount.
6. Fraud signals: how many transactions had more than 1 login attempt, by channel and occupation?
7. Which account has the highest total amount in each city?
8. How do occupations rank by total amount each month?
9. How does total amount change from one month to the next?
10. Churn: which accounts had no transactions in the last 90 days of the data?

## Charts

### 1. Total spend by month
![Spend by month](charts/1_spend_by_month.png)

### 2. Top 10 accounts by spend
![Top 10 accounts](charts/2_top10_accounts.png)

### 3. Spend by channel
![Spend by channel](charts/3_spend_by_channel.png)

### 4. Average transaction by age group
![Average by age](charts/4_avg_by_age.png)

## Findings
1. Spending dips in April and peaks in late summer.
April 2023 was the lowest month ($41,004), about 34% below the 2023 monthly average of about $62,100. August and September were the highest (about $71,400-72,800), about 16% above average.

2. No single customer or channel dominates spending.
The top 10 accounts made only 5.7% of total spending ($42,961 of $747,556). ATM, Branch and Online each handle 32-34% of spending, and Branch has the most transactions (868 of 2,512).

3. Younger and older customers spend more per transaction than middle-aged customers.
Customers aged 18-24 have the highest average transaction ($315.88) and those aged 60+ are close behind ($312.49). Customers aged 40-59 have the lowest average ($275.83, about 13% lower), but they make the most transactions (819).

## Limitations
- January 2024 has only a few days of data, so it was left out of the
  monthly trend.
- The dataset has no spending category column, so I analysed by channel,
  age and account instead.
- The data looks very balanced, which suggests it may be partly synthetic,
  so findings should be checked on real bank data.

## How to Run
1. Load the CSV into PostgreSQL as table `bank_transactions`.
2. Run the SQL files in `queries/`.
3. Open `analysis.ipynb`, set your database connection, and run all cells.

## Project Structure
project1-bank-analysis/
├── README.md
├── analysis.ipynb
├── queries/
└── charts/