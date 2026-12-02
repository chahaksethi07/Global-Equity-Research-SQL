
-- PROJECT: Global Equity Research
-- ANALYSIS 1: Price-to-Earnings (P/E) Ratio
-- Objective: Compare the valuation of companies using FY2025 EPS
-- and market prices as of 31 December 2025.

SELECT
    c.Company_Name,
    sec.Ticker,
    fs.Fiscal_Year,
    mp.Price_Date,
    mp.Close_Price AS Market_Price,
    fs.EPS,

    ROUND(
        mp.Close_Price / fs.EPS,
        2
    ) AS PE_Ratio

FROM Securities sec

INNER JOIN Companies c
    ON sec.Company_ID = c.Company_ID

INNER JOIN Market_Prices mp
    ON sec.Security_ID = mp.Security_ID

INNER JOIN Financial_Statements fs
    ON c.Company_ID = fs.Company_ID

WHERE fs.EPS > 0
    AND fs.Fiscal_Year = 2025
    AND mp.Price_Date = '2025-12-31'

ORDER BY PE_Ratio DESC;
