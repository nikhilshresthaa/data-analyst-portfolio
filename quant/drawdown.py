import yfinance as yf

data = yf.download("NQ=F", start="2020-01-01", end="2020-12-31")
price = data["Close"]["NQ=F"]

returns = price.pct_change()
cum = (1 + returns).cumprod()
peak = cum.cummax()
drawdown = (cum - peak) / peak

print("Max drawdown:", round(drawdown.min() * 100,2), "%")
print("Date:", drawdown.idxmin().date())