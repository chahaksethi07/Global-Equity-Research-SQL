WITH Performance AS (

    SELECT
        c.Company_Name,
        fs.Company_ID,
        fs.Fiscal_Year,
        fs.Revenue,
        fs.Net_Income,
        fs.Total_Equity,

        LAG(fs.Revenue) OVER (
            PARTITION BY fs.Company_ID
            ORDER BY fs.Fiscal_Year
        ) AS Previous_Revenue,

        LAG(fs.Net_Income) OVER (
            PARTITION BY fs.Company_ID
            ORDER BY fs.Fiscal_Year
        ) AS Previous_Net_Income

    FROM Financial_Statements fs

    INNER JOIN Companies c
        ON fs.Company_ID = c.Company_ID
)

SELECT
    Company_Name,
    Fiscal_Year,
    Revenue,
    Net_Income,

    ROUND(
        (Revenue - Previous_Revenue) * 100.0
        / NULLIF(Previous_Revenue, 0), 2
    ) AS Revenue_Growth_Percent,

    ROUND(
        (Net_Income - Previous_Net_Income) * 100.0
        / NULLIF(Previous_Net_Income, 0), 2
    ) AS Net_Income_Growth_Percent,

    ROUND(
        Net_Income * 100.0
        / NULLIF(Revenue, 0), 2
    ) AS Net_Profit_Margin,

    ROUND(
        Net_Income * 100.0
        / NULLIF(Total_Equity, 0), 2
    ) AS ROE_Percent

FROM Performance

ORDER BY Company_Name, Fiscal_Year;