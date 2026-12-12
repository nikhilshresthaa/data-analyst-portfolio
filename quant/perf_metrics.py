def daily_returns(price):
    return price.pct_change()
def volatility(returns):
    return returns.std() * (252 ** 0.5)
def max_drawdown(returns):
    cum = (1 + returns).cumprod()
    peak = cum.cummax()
    drawdown = (cum - peak) / peak
    return drawdown.min()
def sharpe(returns):
    avg = returns.mean()
    risk = returns.std()
    return (avg / risk) * (252 ** 0.5)
def cagr(returns):
    growth = (1 + returns).cumprod()      # growth of $1
    end = growth.iloc[-1]                 # final value
    years = len(returns) / 252            # trading days → years
    return end ** (1 / years) - 1         # yearly growth rate


import yfinance as yf
price = yf.download("NQ=F", start="2020-01-01", end="2020-12-31")["Close"]["NQ=F"]
r = daily_returns(price)
df = yf.download("SPY", period="5y")
returns = df["Close"].squeeze().pct_change().dropna()

print(f"Volatility: {volatility(r):.2%}")
print(f"Max drawdown: {max_drawdown(r):.2%}")
print(f"Sharpe: {sharpe(r):.2f}")
print(f"SPY CAGR: {cagr(returns):.2%}")