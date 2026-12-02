WITH Company_Metrics AS (

    SELECT
        c.Company_Name,
        sec.Ticker,
        fs.Fiscal_Year,
        mp.Price_Date,
        mp.Close_Price AS Market_Price,
        fs.EPS,
        fs.Revenue,
        fs.Net_Income,
        fs.Total_Equity,
        fs.Total_Debt,
        fs.Operating_Cash_Flow,
        fs.Capital_Expenditure,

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
            fs.Total_Debt * 1.0 / NULLIF(fs.Total_Equity, 0), 2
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
),


Screening_Results AS (

    SELECT
        *,

        CASE
            WHEN EPS <= 0
                THEN 'Fails: Non-positive EPS'

            WHEN ROE_Percent IS NULL
                OR Debt_to_Equity IS NULL
                OR FCF_Margin_Percent IS NULL
                THEN 'Review: Missing financial data'

            WHEN PE_Ratio <= 30
             AND ROE_Percent >= 15
             AND Debt_to_Equity <= 1
             AND FCF_Margin_Percent >= 10
                THEN 'Pass: Potential Candidate'

            ELSE 'Fails: Criteria not met'

        END AS Screening_Status

    FROM Company_Metrics
)


SELECT
    Company_Name,
    Ticker,
    Fiscal_Year,
    Market_Price,
    EPS,
    PE_Ratio,
    Earnings_Yield_Percent,
    ROE_Percent,
    Debt_to_Equity,
    FCF_Margin_Percent,
    Screening_Status

FROM Screening_Results

ORDER BY
    CASE
        WHEN Screening_Status = 'Pass: Potential Candidate'
            THEN 1
        WHEN Screening_Status = 'Review: Missing financial data'
            THEN 2
        ELSE 3
    END,
    ROE_Percent DESC;
