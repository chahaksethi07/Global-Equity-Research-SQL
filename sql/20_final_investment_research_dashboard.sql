
WITH Company_Metrics AS (

    SELECT
        c.Company_ID,
        c.Company_Name,
        sec.Ticker,
        fs.Fiscal_Year,
        mp.Price_Date,
        mp.Close_Price AS Market_Price,
        fs.EPS,
        fs.Revenue,
        fs.Net_Income,
        fs.Total_Assets,
        fs.Total_Debt,
        fs.Total_Equity,
        fs.Operating_Cash_Flow,
        fs.Capital_Expenditure,

        ROUND(
            mp.Close_Price / NULLIF(fs.EPS, 0), 2
        ) AS PE_Ratio,

        ROUND(
            fs.EPS * 100.0 / NULLIF(mp.Close_Price, 0), 2
        ) AS Earnings_Yield_Percent,

        ROUND(
            fs.Net_Income * 100.0 /
            NULLIF(fs.Total_Equity, 0), 2
        ) AS ROE_Percent,

        ROUND(
            fs.Total_Debt * 1.0 /
            NULLIF(fs.Total_Equity, 0), 2
        ) AS Debt_to_Equity,

        ROUND(
            (fs.Operating_Cash_Flow - fs.Capital_Expenditure)
            * 100.0 / NULLIF(fs.Revenue, 0), 2
        ) AS FCF_Margin_Percent

    FROM Companies c

    INNER JOIN Securities sec
        ON c.Company_ID = sec.Company_ID

    INNER JOIN Market_Prices mp
        ON sec.Security_ID = mp.Security_ID

    INNER JOIN Financial_Statements fs
        ON c.Company_ID = fs.Company_ID

    WHERE fs.Fiscal_Year = 2025
      AND mp.Price_Date = '2025-12-31'
)

SELECT *
FROM Company_Metrics
ORDER BY Company_Name;



WITH Company_Metrics AS (

    SELECT
        c.Company_Name,
        sec.Ticker,
        mp.Close_Price / NULLIF(fs.EPS, 0) AS PE_Ratio

    FROM Companies c

    INNER JOIN Securities sec
        ON c.Company_ID = sec.Company_ID

    INNER JOIN Market_Prices mp
        ON sec.Security_ID = mp.Security_ID

    INNER JOIN Financial_Statements fs
        ON c.Company_ID = fs.Company_ID

    WHERE fs.Fiscal_Year = 2025
      AND mp.Price_Date = '2025-12-31'
      AND fs.EPS > 0
)

SELECT
    Company_Name,
    Ticker,
    ROUND(PE_Ratio, 2) AS PE_Ratio,
    RANK() OVER (ORDER BY PE_Ratio ASC) AS Valuation_Rank
FROM Company_Metrics
ORDER BY PE_Ratio ASC;



SELECT
    c.Company_Name,
    sec.Ticker,
    fs.Net_Income,
    fs.Total_Equity,

    ROUND(
        fs.Net_Income * 100.0 /
        NULLIF(fs.Total_Equity, 0), 2
    ) AS ROE_Percent,

    RANK() OVER (
        ORDER BY
            fs.Net_Income * 1.0 /
            NULLIF(fs.Total_Equity, 0) DESC
    ) AS Profitability_Rank

FROM Companies c

INNER JOIN Securities sec
    ON c.Company_ID = sec.Company_ID

INNER JOIN Financial_Statements fs
    ON c.Company_ID = fs.Company_ID

WHERE fs.Fiscal_Year = 2025
ORDER BY Profitability_Rank;



SELECT
    c.Company_Name,
    sec.Ticker,
    fs.Total_Debt,
    fs.Total_Equity,

    ROUND(
        fs.Total_Debt * 1.0 /
        NULLIF(fs.Total_Equity, 0), 2
    ) AS Debt_to_Equity,

    RANK() OVER (
        ORDER BY
            fs.Total_Debt * 1.0 /
            NULLIF(fs.Total_Equity, 0) ASC
    ) AS Leverage_Rank

FROM Companies c

INNER JOIN Securities sec
    ON c.Company_ID = sec.Company_ID

INNER JOIN Financial_Statements fs
    ON c.Company_ID = fs.Company_ID

WHERE fs.Fiscal_Year = 2025
ORDER BY Leverage_Rank;



SELECT
    c.Company_Name,
    sec.Ticker,
    fs.Revenue,
    fs.Operating_Cash_Flow,
    fs.Capital_Expenditure,

    fs.Operating_Cash_Flow -
    fs.Capital_Expenditure AS Free_Cash_Flow,

    ROUND(
        (fs.Operating_Cash_Flow - fs.Capital_Expenditure)
        * 100.0 / NULLIF(fs.Revenue, 0), 2
    ) AS FCF_Margin_Percent

FROM Companies c

INNER JOIN Securities sec
    ON c.Company_ID = sec.Company_ID

INNER JOIN Financial_Statements fs
    ON c.Company_ID = fs.Company_ID

WHERE fs.Fiscal_Year = 2025
ORDER BY Free_Cash_Flow DESC;



SELECT
    c.Company_Name,
    sec.Ticker,

    COUNT(DISTINCT fs.Fiscal_Year) AS Financial_Years_Available,

    COUNT(DISTINCT mp.Price_Date) AS Market_Price_Dates,

    MAX(fs.Fiscal_Year) AS Latest_Financial_Year,

    MAX(mp.Price_Date) AS Latest_Market_Price_Date

FROM Companies c

INNER JOIN Securities sec
    ON c.Company_ID = sec.Company_ID

LEFT JOIN Financial_Statements fs
    ON c.Company_ID = fs.Company_ID

LEFT JOIN Market_Prices mp
    ON sec.Security_ID = mp.Security_ID

GROUP BY
    c.Company_ID,
    c.Company_Name,
    sec.Ticker

ORDER BY c.Company_Name;

