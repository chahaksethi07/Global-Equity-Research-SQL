INSERT INTO Sectors
(Sector_ID, Sector_Name, Industry_Name)
VALUES
(1, 'Technology', 'Software and IT Services'),
(2, 'Banking', 'Commercial Banking'),
(3, 'Energy', 'Oil, Gas and Energy'),
(4, 'Semiconductors', 'Chip Manufacturing'),
(5, 'Consumer Discretionary', 'E-commerce and Retail'),
(6, 'Communication Services', 'Internet and Digital Services');

INSERT INTO Exchanges
(Exchange_ID, Exchange_Name, Exchange_Code, Country, Currency)
VALUES
(1, 'National Stock Exchange of India', 'NSE', 'India', 'INR'),
(2, 'BSE Limited', 'BSE', 'India', 'INR'),
(3, 'NASDAQ Stock Market', 'NASDAQ', 'USA', 'USD'),
(4, 'New York Stock Exchange', 'NYSE', 'USA', 'USD');

INSERT INTO Companies
(Company_ID, Company_Name, Country, Reporting_Currency,
 Fiscal_Year_End, Sector_ID)
VALUES
(101, 'Reliance Industries', 'India', 'INR', '03-31', 3),
(102, 'HDFC Bank', 'India', 'INR', '03-31', 2),
(103, 'Tata Consultancy Services', 'India', 'INR', '03-31', 1),
(104, 'Infosys', 'India', 'INR', '03-31', 1),
(105, 'ICICI Bank', 'India', 'INR', '03-31', 2),
(201, 'Apple Inc.', 'USA', 'USD', '09-30', 1),
(202, 'Microsoft Corporation', 'USA', 'USD', '06-30', 1),
(203, 'NVIDIA Corporation', 'USA', 'USD', '01-31', 4),
(204, 'Amazon.com Inc.', 'USA', 'USD', '12-31', 5),
(205, 'Alphabet Inc.', 'USA', 'USD', '12-31', 6);

INSERT INTO Securities
(Security_ID, Company_ID, Exchange_ID, Ticker,
 ISIN, Security_Type, Listing_Currency, Listing_Status)
VALUES
(1001, 101, 1, 'RELIANCE', 'INE002A01018', 'Equity', 'INR', 'Active'),
(1002, 102, 1, 'HDFCBANK', 'INE040A01034', 'Equity', 'INR', 'Active'),
(1003, 103, 1, 'TCS', 'INE467B01029', 'Equity', 'INR', 'Active'),
(1004, 104, 1, 'INFY', 'INE009A01021', 'Equity', 'INR', 'Active'),
(1005, 105, 1, 'ICICIBANK', 'INE090A01021', 'Equity', 'INR', 'Active'),
(2001, 201, 3, 'AAPL', 'US0378331005', 'Equity', 'USD', 'Active'),
(2002, 202, 3, 'MSFT', 'US5949181045', 'Equity', 'USD', 'Active'),
(2003, 203, 3, 'NVDA', 'US67066G1040', 'Equity', 'USD', 'Active'),
(2004, 204, 3, 'AMZN', 'US0231351067', 'Equity', 'USD', 'Active'),
(2005, 205, 3, 'GOOGL', 'US02079K3059', 'Equity', 'USD', 'Active');

