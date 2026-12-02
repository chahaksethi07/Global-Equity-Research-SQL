
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS Sectors (
    Sector_ID INTEGER PRIMARY KEY,
    Sector_Name TEXT NOT NULL UNIQUE,
    Industry_Name TEXT
);

CREATE TABLE IF NOT EXISTS Companies (
    Company_ID INTEGER PRIMARY KEY,
    Company_Name TEXT NOT NULL,
    Country TEXT NOT NULL,
    Reporting_Currency TEXT NOT NULL,
    Fiscal_Year_End TEXT,
    Sector_ID INTEGER NOT NULL,

    FOREIGN KEY (Sector_ID)
        REFERENCES Sectors(Sector_ID)
);

CREATE TABLE IF NOT EXISTS Exchanges (
    Exchange_ID INTEGER PRIMARY KEY,
    Exchange_Name TEXT NOT NULL,
    Exchange_Code TEXT NOT NULL UNIQUE,
    Country TEXT NOT NULL,
    Currency TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Securities (
    Security_ID INTEGER PRIMARY KEY,
    Company_ID INTEGER NOT NULL,
    Exchange_ID INTEGER NOT NULL,
    Ticker TEXT NOT NULL,
    ISIN TEXT,
    Security_Type TEXT NOT NULL,
    Listing_Currency TEXT NOT NULL,
    Listing_Status TEXT DEFAULT 'Active',

    FOREIGN KEY (Company_ID)
        REFERENCES Companies(Company_ID),

    FOREIGN KEY (Exchange_ID)
        REFERENCES Exchanges(Exchange_ID),

    UNIQUE (Exchange_ID, Ticker)
);
