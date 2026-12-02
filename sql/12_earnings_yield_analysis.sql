
SELECT
    c.Company_Name,
    sec.Ticker,
    mp.Close_Price AS Market_Price,
    fs.EPS,

    ROUND(
        (fs.EPS / mp.Close_Price) * 100,
        2
    ) AS Earnings_Yield_Percent

FROM Securities sec

INNER JOIN Companies c
    ON sec.Company_ID = c.Company_ID

INNER JOIN Market_Prices mp
    ON sec.Security_ID = mp.Security_ID

INNER JOIN Financial_Statements fs
    ON c.Company_ID = fs.Company_ID

WHERE fs.Fiscal_Year = 2025
  AND mp.Price_Date = '2025-12-31'
  AND mp.Close_Price > 0

ORDER BY Earnings_Yield_Percent DESC;
