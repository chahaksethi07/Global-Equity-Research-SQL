# Global Equity Research SQL Project

## 1. Project Overview

The **Global Equity Research SQL Project** is a financial data analysis project developed using SQLite. It demonstrates how SQL can be used to organize financial information, analyze company performance, evaluate stock valuation, compare companies across sectors, and identify potential investment research candidates.

The project covers 10 companies across different industries, including technology, banking, IT services, diversified businesses, and semiconductors.

## 2. Project Objectives

- Build a relational database for company, security, market price, and financial statement information.
- Store and retrieve structured financial data using SQL.
- Analyze company financial performance across multiple fiscal years.
- Calculate valuation and profitability ratios.
- Compare companies across sectors.
- Develop investment screening criteria.
- Perform data quality and validation checks.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| SQLite | Relational database management |
| SQL | Data retrieval, analysis, and validation |
| Visual Studio Code | SQL development environment |
| Terminal | Executing SQL scripts |

## 4. Database Overview

The database is named `global_equity_research.db`.

It contains six main tables:
### Database Tables

| Table Name | Records | Description |
|---|---:|---|
| Companies | 10 | Stores company master information |
| Securities | 10 | Stores stock and security details |
| Market_Prices | 10 | Stores historical market prices |
| Financial_Statements | 30 | Stores financial data across fiscal years |
| Exchanges | 4 | Stores stock exchange reference data |
| Sectors | 6 | Stores industry and sector classifications |

The database contains 6 tables and 70 records.

### Sample Database Coverage

- 10 companies
- 10 securities
- 10 market price records
- 30 financial statement records
- 3 fiscal years: 2023, 2024, and 2025

## 5. Project Structure

```text
Global_Equity_Research_SQL/
│
├── sql/
│   ├── 01_create_reference_tables.sql
│   ├── 02_insert_reference_data.sql
│   ├── 03_company_universe.sql
│   ├── 04_create_financial_tables.sql
│   ├── 05_add_banking_metrics.sql
│   ├── 06_insert_financial_data.sql
│   ├── 07_insert_nonbank_financial_data.sql
│   ├── 08_company_financial_trends.sql
│   ├── 09_banking_sector_analysis.sql
│   ├── 10_insert_market_prices.sql
│   ├── 11_valuation_analysis.sql
│   ├── 12_earnings_yield_analysis.sql
│   ├── 13_financial_performance_analysis.sql
│   ├── 14_debt_and_liquidity_analysis.sql
│   ├── 15_cash_flow_analysis.sql
│   ├── 16_company_comparative_scorecard.sql
│   ├── 17_sector_comparison_analysis.sql
│   ├── 18_investment_screening_analysis.sql
│   ├── 19_data_quality_validation.sql
│   └── 20_final_investment_research_dashboard.sql
│
├── global_equity_research.db
└── README.md
```

## 6. SQL Concepts Used

- CREATE TABLE and INSERT INTO
- SELECT and WHERE
- ORDER BY and GROUP BY
- Aggregate functions: SUM, AVG, COUNT, MAX
- INNER JOIN and LEFT JOIN
- Common Table Expressions (CTEs)
- Subqueries
- CASE statements
- NULLIF and COALESCE
- ROUND
- Window functions: RANK and ROW_NUMBER
- Data validation and duplicate detection
- Foreign key relationships

## 7. Financial Analysis Performed

### A. Company Financial Trends
Analyzed company financial information across fiscal years to understand changes in financial performance.

### B. Banking Sector Analysis
Examined banking financial metrics separately from non-banking companies.

### C. Valuation Analysis
Calculated the Price-to-Earnings (P/E) ratio:

P/E Ratio = Market Price / Earnings Per Share

### D. Earnings Yield Analysis
Calculated earnings yield:

Earnings Yield = EPS / Market Price × 100

### E. Financial Performance Analysis
Calculated profitability metrics, including:

- Net Profit Margin
- Return on Equity (ROE)

### F. Debt and Liquidity Analysis
Examined:

- Debt-to-Equity Ratio
- Current Ratio
- Other available liquidity indicators

### G. Cash Flow Analysis
Calculated free cash flow and cash flow margins where the required data was available.

Free Cash Flow = Operating Cash Flow − Capital Expenditure

### H. Comparative Company Scorecard
Consolidated key financial metrics to compare companies.

### I. Sector Comparison
Compared average financial and valuation metrics across sectors.

### J. Investment Screening
Applied financial screening criteria to identify companies for further research.

## 8. Data Quality and Validation

The project includes checks for:

- Duplicate market price records
- Duplicate financial statement records
- Missing market price values
- Invalid market prices
- Invalid financial statement values
- Unmatched company and security records
- Foreign key violations
- Overall database record counts

## 9. Key Findings

Based on the project's sample dataset for fiscal year 2025:

- NVIDIA had the lowest P/E ratio among the companies analyzed.
- Apple recorded the highest calculated ROE.
- Infosys had the lowest Debt-to-Equity ratio.
- Reliance Industries recorded the highest calculated free cash flow.
- NVIDIA recorded the highest calculated FCF margin among companies with available data.

These results are descriptive findings from the project's sample data and are not investment recommendations.

## 10. Data Limitations

- The project uses sample financial and market data for learning and demonstration.
- The data should not be interpreted as verified live financial information.
- Market prices are available for one date, 31 December 2025, so historical stock-return analysis is not included.
- Some banking cash flow fields, including capital expenditure, are unavailable. Conventional corporate free cash flow comparisons are therefore not appropriate for those records.
- Financial ratios should be interpreted in the context of each company's industry.

## 11. How to Run the Project

### Prerequisites

Install SQLite and Visual Studio Code.

### Run SQL scripts

From the project root directory, execute:

```bash
sqlite3 global_equity_research.db < sql/01_create_reference_tables.sql
```

To execute an individual analysis file:

```bash
sqlite3 -header -column global_equity_research.db < sql/20_final_investment_research_dashboard.sql
```

To view available tables:

```bash
sqlite3 global_equity_research.db ".tables"
```

**Note:** The scripts are organized in execution order. Run the database creation and data insertion scripts before the analysis scripts. Running insertion scripts again may create duplicate records unless the scripts include duplicate-handling logic.

## 12. Conclusion

This project demonstrates the application of SQL in financial data management and equity research. It combines relational database design, financial ratio calculations, company comparisons, sector analysis, investment screening, and data validation into one structured research workflow.

The project helped develop practical skills in SQL, financial data analysis, and interpreting company-level financial information.