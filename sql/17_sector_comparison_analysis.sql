WITH Company_Metrics AS (

    SELECT
        c.Company_Name,
        fs.Fiscal_Year,
        fs.Revenue,
        fs.EPS,
        fs.Net_Income,
        fs.Total_Equity,
        fs.Total_Debt,
        fs.Operating_Cash_Flow,
        fs.Capital_Expenditure,
        mp.Close_Price AS Market_Price,

        -- Price-to-Earnings Ratio
        ROUND(
            mp.Close_Price / NULLIF(fs.EPS, 0),
            2
        ) AS PE_Ratio,

        -- Earnings Yield
        ROUND(
            fs.EPS * 100.0 / NULLIF(mp.Close_Price, 0),
            2
        ) AS Earnings_Yield_Percent,

        -- Return on Equity
        ROUND(
            fs.Net_Income * 100.0 / NULLIF(fs.Total_Equity, 0),
            2
        ) AS ROE_Percent,

        -- Debt-to-Equity Ratio
        ROUND(
            fs.Total_Debt * 1.0 / NULLIF(fs.Total_Equity, 0),
            2
        ) AS Debt_to_Equity,

        -- Free Cash Flow Margin
        ROUND(
            (fs.Operating_Cash_Flow - fs.Capital_Expenditure)
            * 100.0 / NULLIF(fs.Revenue, 0),
            2
        ) AS FCF_Margin_Percent

    FROM Financial_Statements fs

    INNER JOIN Companies c
        ON fs.Company_ID = c.Company_ID

    INNER JOIN Securities sec
        ON c.Company_ID = sec.Company_ID

    INNER JOIN Market_Prices mp
        ON sec.Security_ID = mp.Security_ID

    WHERE mp.Price_Date = '2025-12-31'
),


Sector_Data AS (

    SELECT
        *,

        CASE
            WHEN Company_Name IN (
                'HDFC Bank',
                'ICICI Bank'
            )
                THEN 'Banking'

            WHEN Company_Name IN (
                'Infosys',
                'Tata Consultancy Services'
            )
                THEN 'IT Services'

            WHEN Company_Name = 'NVIDIA Corporation'
                THEN 'Semiconductors'

            WHEN Company_Name = 'Reliance Industries'
                THEN 'Diversified'

            WHEN Company_Name IN (
                'Apple Inc.',
                'Microsoft Corporation'
            )
                THEN 'Technology'

            WHEN Company_Name IN (
                'Amazon.com Inc.',
                'Alphabet Inc.'
            )
                THEN 'Consumer & Internet'

            ELSE 'Other'

        END AS Sector

    FROM Company_Metrics

    WHERE Fiscal_Year = 2025
)


SELECT
    Sector,

    COUNT(DISTINCT Company_Name)
        AS Number_of_Companies,

    ROUND(AVG(PE_Ratio), 2)
        AS Average_PE,

    ROUND(AVG(Earnings_Yield_Percent), 2)
        AS Average_Earnings_Yield,

    ROUND(AVG(ROE_Percent), 2)
        AS Average_ROE,

    ROUND(AVG(Debt_to_Equity), 2)
        AS Average_Debt_to_Equity,

    ROUND(AVG(FCF_Margin_Percent), 2)
        AS Average_FCF_Margin

FROM Sector_Data

GROUP BY Sector

ORDER BY Average_PE;
