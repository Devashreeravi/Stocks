select * from stockss;

-- View all data for a specific stock
SELECT *
FROM stocks
WHERE Ticker = 'AAPL'
ORDER BY Date ASC;

-- Calculate Daily Return (%)
SELECT 
    Ticker,
    Date,
    ((Close - Open) / Open) * 100 AS Daily_Return_Percent
FROM stocks
ORDER BY Date;

-- Calculate Average Price (OHLC average)
SELECT 
    Ticker,
    Date,
    (High + Low + Close) / 3 AS Average_Price
FROM stocks;

-- Classify Candle Type (Bullish / Bearish)
SELECT 
    Ticker,
    Date,
    CASE 
        WHEN Close > Open THEN 'Bullish'
        ELSE 'Bearish'
    END AS Candle_Type
FROM stocks;

-- Get the Highest Closing Price per Stock
SELECT 
    Ticker,
    MAX(Close) AS Highest_Close
FROM stocks
GROUP BY Ticker;


-- Get Average Daily Volume per Stock

SELECT 
    Ticker,
    AVG(Volume) AS Avg_Volume
FROM stocks
GROUP BY Ticker
ORDER BY Avg_Volume DESC;





-- Moving Average (7-day Close Price)
SELECT 
    Ticker,
    Date,
    Close,
    AVG(Close) OVER (PARTITION BY Ticker ORDER BY Date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS MA7
FROM stocks;


-- Find Most Volatile Stocks (using STD of returns)
SELECT 
    Ticker,
    STDDEV((Close - Open)/Open * 100) AS Return_Volatility
FROM stocks
GROUP BY Ticker
ORDER BY Return_Volatility DESC;


-- Monthly Average Close Price
SELECT 
    Ticker,
    YEAR(Date) AS Year,
    MONTH(Date) AS Month,
    AVG(Close) AS Avg_Close
FROM stocks
GROUP BY Ticker, YEAR(Date), MONTH(Date)
ORDER BY Year, Month;



-- Top 5 Days with Highest Trading Volume per Stock
SELECT *
FROM (
    SELECT 
        Ticker,
        Date,
        Volume,
        RANK() OVER (PARTITION BY Ticker ORDER BY Volume DESC) AS vol_rank
    FROM stocks
) ranked
WHERE vol_rank <= 5;