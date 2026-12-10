import yfinance as yf
import matplotlib.pyplot as plt

data = yf.download(["SPY", "BTC-USD"], start="2020-01-01")["Close"]
data = data.dropna()
print(data.head())
print(data.tail())



# Daily returns
returns = data.pct_change().dropna()

# Growth of $1
cum = (1 + returns).cumprod()

# Plot
cum.plot(title="Growth of $1: SPY vs BTC (2020 to now)")
plt.ylabel("Value of $1")
plt.show()

print(cum.tail(1))