SELECT
    c.Company_Name,
    fs.Fiscal_Year,

    fs.Total_Debt,
    fs.Total_Equity,
    fs.Total_Assets,
    fs.Operating_Cash_Flow,
    fs.Net_Income,

    -- Debt to Equity Ratio
    ROUND(
        fs.Total_Debt / NULLIF(fs.Total_Equity, 0),
        2
    ) AS Debt_to_Equity,

    -- Debt to Assets Ratio (%)
    ROUND(
        fs.Total_Debt * 100.0 / NULLIF(fs.Total_Assets, 0),
        2
    ) AS Debt_to_Assets_Percent,

    -- Operating Cash Flow to Net Income
    ROUND(
        fs.Operating_Cash_Flow / NULLIF(fs.Net_Income, 0),
        2
    ) AS Cash_Flow_to_Net_Income,

    -- Operating Cash Flow Margin (%)
    ROUND(
        fs.Operating_Cash_Flow * 100.0
        / NULLIF(fs.Revenue, 0),
        2
    ) AS Operating_Cash_Flow_Margin

FROM Financial_Statements fs

INNER JOIN Companies c
    ON fs.Company_ID = c.Company_ID

ORDER BY
    c.Company_Name,
    fs.Fiscal_Year;