PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS Financial_Statements (
    Financial_ID INTEGER PRIMARY KEY,

    Company_ID INTEGER NOT NULL,

    Fiscal_Year INTEGER NOT NULL,
    Period_End_Date TEXT NOT NULL,

    Reporting_Currency TEXT NOT NULL,

    Revenue REAL CHECK (Revenue >= 0),
    Cost_of_Revenue REAL CHECK (Cost_of_Revenue >= 0),
    Gross_Profit REAL,
    Operating_Income REAL,
    EBITDA REAL,
    Net_Income REAL,

    EPS REAL,

    Total_Assets REAL CHECK (Total_Assets >= 0),
    Total_Debt REAL CHECK (Total_Debt >= 0),
    Total_Equity REAL,

    Operating_Cash_Flow REAL,
    Capital_Expenditure REAL CHECK (Capital_Expenditure >= 0),

    FOREIGN KEY (Company_ID)
        REFERENCES Companies(Company_ID),

    UNIQUE (Company_ID, Period_End_Date)
);

CREATE TABLE IF NOT EXISTS Market_Prices (
    Price_ID INTEGER PRIMARY KEY,

    Security_ID INTEGER NOT NULL,
    Price_Date TEXT NOT NULL,

    Open_Price REAL NOT NULL CHECK (Open_Price > 0),
    High_Price REAL NOT NULL CHECK (High_Price > 0),
    Low_Price REAL NOT NULL CHECK (Low_Price > 0),
    Close_Price REAL NOT NULL CHECK (Close_Price > 0),

    Adjusted_Close REAL CHECK (Adjusted_Close > 0),

    Trading_Volume INTEGER CHECK (Trading_Volume >= 0),

    FOREIGN KEY (Security_ID)
        REFERENCES Securities(Security_ID),

    UNIQUE (Security_ID, Price_Date),

    CHECK (High_Price >= Low_Price),
    CHECK (High_Price >= Open_Price),
    CHECK (High_Price >= Close_Price),
    CHECK (Low_Price <= Open_Price),
    CHECK (Low_Price <= Close_Price)
);
