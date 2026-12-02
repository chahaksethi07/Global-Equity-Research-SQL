WITH Banking_Data AS (
    SELECT
        c.Company_Name,
        f.Fiscal_Year,
        f.Reporting_Currency,
        f.Net_Interest_Income,
        f.Provisions,
        f.Pre_Provision_Operating_Profit,
        f.Net_Income,
        f.Total_Assets,
        f.Total_Equity,

        LAG(f.Net_Interest_Income) OVER (
            PARTITION BY c.Company_ID
            ORDER BY f.Fiscal_Year
        ) AS Previous_NII,

        LAG(f.Provisions) OVER (
            PARTITION BY c.Company_ID
            ORDER BY f.Fiscal_Year
        ) AS Previous_Provisions

    FROM Financial_Statements f

    INNER JOIN Companies c
        ON f.Company_ID = c.Company_ID

    WHERE c.Company_ID IN (102, 105)
)

SELECT
    Company_Name,
    Fiscal_Year,
    Reporting_Currency,
    Net_Interest_Income,

    ROUND(
        (Net_Interest_Income - Previous_NII)
        * 100.0 / NULLIF(Previous_NII, 0),
        2
    ) AS NII_Growth_Percentage,

    Provisions,

    ROUND(
        (Provisions - Previous_Provisions)
        * 100.0 / NULLIF(Previous_Provisions, 0),
        2
    ) AS Provision_Growth_Percentage,

    Pre_Provision_Operating_Profit,

    ROUND(
        Pre_Provision_Operating_Profit * 100.0
        / NULLIF(Net_Interest_Income, 0),
        2
    ) AS PPOP_to_NII_Percentage,

    ROUND(
        Net_Income * 100.0 / NULLIF(Total_Assets, 0),
        2
    ) AS ROA_Percentage,

    ROUND(
        Net_Income * 100.0 / NULLIF(Total_Equity, 0),
        2
    ) AS ROE_Percentage,

    ROUND(
        Provisions * 100.0 / NULLIF(Net_Interest_Income, 0),
        2
    ) AS Provisions_to_NII_Percentage

FROM Banking_Data

ORDER BY Company_Name, Fiscal_Year;
