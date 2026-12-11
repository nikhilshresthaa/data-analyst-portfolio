# Schema

Data: Kaggle bank transactions dataset
Rows: 2512  |  Dates: 2023-01-02  to 2024-01-01 

## bank_transactions (main table) — one row per transaction
| column | meaning |
|---|---|
| transaction_id | unique ID of the transaction |
| account_id | which account (links to customers) |
| amount | amount in USD |
| transaction_date | date and time |
| transaction_type | Debit or Credit |
| location | US city |
| channel | ATM, Online or Branch |
| account_balance | balance after the transaction |
| customer_age | age of account holder |
| customer_occupation | Student, Retired, Doctor or Engineer |
| device_id | device used |
| ip_address | IP address used |
| merchant_id | merchant paid |
| transaction_duration | seconds the transaction took |
| login_attempts | login tries before the transaction |
| previous_transaction_date | date of the account's previous transaction |

## customers — one row per account
| column | meaning |
|---|---|
| account_id | unique account ID |
| customer_age | age |
| customer_occupation | Student, Retired, Doctor or Engineer |