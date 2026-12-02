
SELECT
    c.Company_Name,
    fs.Fiscal_Year,

    fs.Revenue,
    fs.Net_Income,
    fs.Operating_Cash_Flow,
    fs.Capital_Expenditure,

    -- Free Cash Flow
    ROUND(
        fs.Operating_Cash_Flow - fs.Capital_Expenditure,
        2
    ) AS Free_Cash_Flow,

    -- Operating Cash Flow to Net Income
    ROUND(
        fs.Operating_Cash_Flow /
        NULLIF(fs.Net_Income, 0),
        2
    ) AS Cash_Conversion_Ratio,

    -- Free Cash Flow Margin
    ROUND(
        (fs.Operating_Cash_Flow - fs.Capital_Expenditure)
        * 100.0 / NULLIF(fs.Revenue, 0),
        2
    ) AS FCF_Margin_Percent,

    -- Capital Expenditure as % of Revenue
    ROUND(
        fs.Capital_Expenditure * 100.0 /
        NULLIF(fs.Revenue, 0),
        2
    ) AS Capex_Intensity_Percent

FROM Financial_Statements fs

INNER JOIN Companies c
    ON fs.Company_ID = c.Company_ID

ORDER BY
    c.Company_Name,
    fs.Fiscal_Year;
