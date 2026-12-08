import yfinance as yf

# 1. Download 5 years of SPY daily prices
df = yf.download("SPY", period="5y", auto_adjust=True)
df.columns = df.columns.get_level_values(0)

# 2. Add a daily return column
df["return"] = df["Close"].pct_change()

# 3. Look at the data
print(df.head())
print(df.tail())

# 4. Summary numbers
print("Average daily return:", df["return"].mean())
print("Best day:", df["return"].max())
print("Worst day:", df["return"].min())

# Show all days in 2024
print(df.loc["2024"])

import pandas as pd

# Show every row (no "..." hiding)
pd.set_option("display.max_rows", None)

# Slice 2 months: March and April 2025
two_months = df.loc["2025-03":"2025-04"]
print(two_months[["Close", "return"]])

# Biggest moves in those 2 months
print("Best day:", two_months["return"].idxmax(), two_months["return"].max())
print("Worst day:", two_months["return"].idxmin(), two_months["return"].min())
