SELECT
    c.Company_ID,
    c.Company_Name,
    c.Country,
    s.Sector_Name,
    s.Industry_Name,
    sec.Ticker,
    sec.ISIN,
    sec.Security_Type,
    e.Exchange_Name,
    sec.Listing_Currency

FROM Companies c

INNER JOIN Sectors s
    ON c.Sector_ID = s.Sector_ID

INNER JOIN Securities sec
    ON c.Company_ID = sec.Company_ID

INNER JOIN Exchanges e
    ON sec.Exchange_ID = e.Exchange_ID

ORDER BY
    c.Country,
    s.Sector_Name,
    c.Company_Name;
