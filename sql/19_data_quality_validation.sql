SELECT
    Security_ID,
    Price_Date,
    COUNT(*) AS Duplicate_Count
FROM Market_Prices
GROUP BY
    Security_ID,
    Price_Date
HAVING COUNT(*) > 1;



SELECT
    Company_ID,
    Fiscal_Year,
    COUNT(*) AS Duplicate_Count
FROM Financial_Statements
GROUP BY
    Company_ID,
    Fiscal_Year
HAVING COUNT(*) > 1;



SELECT *
FROM Market_Prices
WHERE
    Security_ID IS NULL
    OR Price_Date IS NULL
    OR Close_Price IS NULL;



SELECT
    Price_ID,
    Security_ID,
    Price_Date,
    Close_Price
FROM Market_Prices
WHERE Close_Price <= 0;



SELECT
    Company_ID,
    Fiscal_Year,
    Revenue,
    Net_Income,
    Total_Assets,
    Total_Debt,
    Total_Equity
FROM Financial_Statements
WHERE
    Revenue < 0
    OR Total_Assets < 0
    OR Total_Debt < 0;


SELECT
    sec.Security_ID,
    sec.Company_ID,
    sec.Ticker
FROM Securities sec
LEFT JOIN Companies c
    ON sec.Company_ID = c.Company_ID
WHERE c.Company_ID IS NULL;



SELECT
    fs.Company_ID,
    fs.Fiscal_Year
FROM Financial_Statements fs
LEFT JOIN Companies c
    ON fs.Company_ID = c.Company_ID
WHERE c.Company_ID IS NULL;



SELECT
    mp.Price_ID,
    mp.Security_ID,
    mp.Price_Date
FROM Market_Prices mp
LEFT JOIN Securities sec
    ON mp.Security_ID = sec.Security_ID
WHERE sec.Security_ID IS NULL;



PRAGMA foreign_key_check;


SELECT 'Companies' AS Table_Name, COUNT(*) AS Total_Records
FROM Companies

UNION ALL

SELECT 'Securities', COUNT(*)
FROM Securities

UNION ALL

SELECT 'Market_Prices', COUNT(*)
FROM Market_Prices

UNION ALL

SELECT 'Financial_Statements', COUNT(*)
FROM Financial_Statements;
