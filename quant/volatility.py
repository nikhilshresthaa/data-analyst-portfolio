import yfinance as yf
import numpy as np

tickers = ["SPY", "QQQ", "BTC-USD"]

for ticker in tickers:
    # 1. Download 5 years of prices
    df = yf.download(ticker, period="5y", auto_adjust=True, progress=False)
    df.columns = df.columns.get_level_values(0)

    # 2. Daily returns
    returns = df["Close"].pct_change()

    # 3. Yearly volatility
    daily_vol = returns.std()              
    yearly_vol = daily_vol * np.sqrt(252)  

    print(ticker, "yearly volatility:", round(yearly_vol * 100, 2), "%")