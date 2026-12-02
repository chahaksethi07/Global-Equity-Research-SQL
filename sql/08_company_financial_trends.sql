WITH Financial_Trends AS (
    SELECT
        c.Company_ID,
        c.Company_Name,
        s.Sector_Name,
        f.Fiscal_Year,
        f.Reporting_Currency,
        f.Revenue,
        f.Net_Income,
        f.Gross_Profit,
        f.Operating_Income,
        f.Total_Equity,
        f.Total_Debt,

        LAG(f.Revenue) OVER (
            PARTITION BY c.Company_ID
            ORDER BY f.Fiscal_Year
        ) AS Previous_Revenue,

        LAG(f.Net_Income) OVER (
            PARTITION BY c.Company_ID
            ORDER BY f.Fiscal_Year
        ) AS Previous_Net_Income

    FROM Financial_Statements f

    INNER JOIN Companies c
        ON f.Company_ID = c.Company_ID

    INNER JOIN Sectors s
        ON c.Sector_ID = s.Sector_ID
)

SELECT
    Company_Name,
    Sector_Name,
    Fiscal_Year,
    Reporting_Currency,

    Revenue,

    ROUND(
        (Revenue - Previous_Revenue)
        * 100.0 / NULLIF(Previous_Revenue, 0),
        2
    ) AS Revenue_Growth_Percentage,

    Net_Income,

    ROUND(
        (Net_Income - Previous_Net_Income)
        * 100.0 / NULLIF(Previous_Net_Income, 0),
        2
    ) AS Net_Income_Growth_Percentage,

    ROUND(
        Gross_Profit * 100.0 / NULLIF(Revenue, 0),
        2
    ) AS Gross_Profit_Margin,

    ROUND(
        Operating_Income * 100.0 / NULLIF(Revenue, 0),
        2
    ) AS Operating_Profit_Margin,

    ROUND(
        Net_Income * 100.0 / NULLIF(Revenue, 0),
        2
    ) AS Net_Profit_Margin,

    ROUND(
        Net_Income * 100.0 / NULLIF(Total_Equity, 0),
        2
    ) AS Return_on_Equity,

    ROUND(
        Total_Debt / NULLIF(Total_Equity, 0),
        2
    ) AS Debt_to_Equity

FROM Financial_Trends

ORDER BY
    Company_Name,
    Fiscal_Year;
