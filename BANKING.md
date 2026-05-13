# Banking Liquidity & RBI Data Analysis (2001–2017)

**End-to-End Data Analytics & Business Intelligence Project**

---

## 📋 Project Objective

Analyzed key **banking liquidity indicators** and **Reserve Bank of India (RBI)** financial statements from 2001 to 2017. The project focuses on understanding trends in **Cash Deposit Ratio (CDR)**, **Money Rates**, and RBI’s **Balance Sheet** (Issue & Banking Department).

**Business Impact**: Provides insights into banking sector liquidity, monetary policy effectiveness, and RBI’s asset-liability management over a 17-year period.

---

## 🛠 Technical Stack

- **Language**          : Python 3
- **Libraries**         : Pandas, NumPy
- **Visualization**     : Power BI Desktop
- **Database**          : SQL Server (T-SQL)
- **Environment**       : Jupyter Notebook

---

## 📊 Dataset Details

- **Time Period**       : 2000-01 to 2017-18
- **Key Datasets**:
  - Cash Deposit Ratio by Bank Class
  - Money Rates (Bank Rate, Lending Rates, Call Money)
  - RBI Banking Department Liabilities & Assets
  - RBI Issue Department Liabilities & Assets

### Key Files

| File Name                                   | Description                                      |
|--------------------------------------------|--------------------------------------------------|
| Raw CSV files                              | Original RBI & Banking data                      |
| `cdr_bank_class_cleaned.csv`               | Long-format Cash Deposit Ratio                   |
| `money_rates_cleaned.csv`                  | Long-format Money Rates                          |
| `rbi_banking_dept_cleaned.csv`             | RBI Banking Department (Long format)             |
| `rbi_issue_dept_cleaned.csv`               | RBI Issue Department (Long format)               |
| `dim_year.csv`                             | Year dimension table                             |
| `BANKING DATABASE QUERIES.sql`             | Analytical SQL queries                           |
| `BANKING PROJECT 2.pbix`                   | Interactive Power BI Dashboard                   |

---

## 🔧 Data Processing Pipeline

### 1. Data Cleaning & Transformation (`BANKING DATASET ANALYSIS.ipynb`)
- Converted wide-format data into long-format (tidy data)
- Handled "NA" values and data type conversions
- Created `start_year` for consistent joining
- Calculated midpoint for lending rate ranges
- Generated dimension table (`dim_year`)

### 2. Key Metrics Analyzed
- Cash Deposit Ratio (CDR) by bank categories
- Bank Rate trends
- Lending rates (SBI & Major Banks)
- Call/Notice Money Rates
- RBI Assets vs Liabilities movement
- Gold, Foreign Securities, and Government Securities holdings

---

## 📈 Key Insights Delivered

- Trend analysis of **Cash Deposit Ratio** across different bank classes
- Impact of **Bank Rate** changes on lending rates and liquidity
- Growth in RBI’s Foreign Securities and Notes in Circulation
- Comparison of liquidity indicators over 17 years

---
## 🚀 How to Use

1. Run `BANKING DATASET ANALYSIS.ipynb` to generate cleaned files
2. Execute SQL queries in `BANKING DATABASE QUERIES.sql`
3. Open `BANKING PROJECT 2.pbix` in Power BI for interactive visuals



**Vinay vikrant khatodiya**  
**Location**: CHANDIGARH, Punjab  

**Project Type**: Banking & Financial Data Analysis | Monetary Policy Insights

**Made with ❤️ for understanding Indian Banking Liquidity Trends**