
WITH Company_Metrics AS (

    SELECT
        c.Company_ID,
        c.Company_Name,
        sec.Ticker,
        fs.Fiscal_Year,

        fs.Revenue,
        fs.Net_Income,
        fs.EPS,
        fs.Total_Debt,
        fs.Total_Equity,
        fs.Operating_Cash_Flow,
        fs.Capital_Expenditure,

        mp.Close_Price AS Market_Price,

        ROUND(
            mp.Close_Price / NULLIF(fs.EPS, 0), 2
        ) AS PE_Ratio,

        ROUND(
            fs.EPS * 100.0 / NULLIF(mp.Close_Price, 0), 2
        ) AS Earnings_Yield_Percent,

        ROUND(
            fs.Net_Income * 100.0 / NULLIF(fs.Total_Equity, 0), 2
        ) AS ROE_Percent,

        ROUND(
            fs.Total_Debt / NULLIF(fs.Total_Equity, 0), 2
        ) AS Debt_to_Equity,

        ROUND(
            (fs.Operating_Cash_Flow - fs.Capital_Expenditure)
            * 100.0 / NULLIF(fs.Revenue, 0), 2
        ) AS FCF_Margin_Percent

    FROM Financial_Statements fs

    INNER JOIN Companies c
        ON fs.Company_ID = c.Company_ID

    INNER JOIN Securities sec
        ON c.Company_ID = sec.Company_ID

    INNER JOIN Market_Prices mp
        ON sec.Security_ID = mp.Security_ID

    WHERE fs.Fiscal_Year = 2025
      AND mp.Price_Date = '2025-12-31'
)

SELECT
    Company_Name,
    Ticker,
    Fiscal_Year,
    Market_Price,
    Revenue,
    Net_Income,
    PE_Ratio,
    Earnings_Yield_Percent,
    ROE_Percent,
    Debt_to_Equity,
    FCF_Margin_Percent

FROM Company_Metrics

ORDER BY PE_Ratio ASC;
