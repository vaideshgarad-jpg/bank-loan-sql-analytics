# 🏦 Bank Loan Report: SQL Analysis and Power BI Dashboard

An end-to-end data analysis project on **38,576 loan applications**. **SQL Server** is used to calculate the metrics, and **Power BI** presents them in a three-page dashboard covering lending volume, repayments, interest rates, debt-to-income ratio and loan quality.

---

## 📑 Table of Contents

1. [Project Overview](#-project-overview)
2. [Business Problem](#-business-problem)
3. [Tools and Skills](#-tools-and-skills)
4. [Project Workflow](#-project-workflow)
5. [Repository Structure](#-repository-structure)
6. [Dataset](#-dataset)
7. [KPI Definitions](#-kpi-definitions)
8. [Results](#-results)
9. [Dashboard](#-dashboard)
10. [SQL Queries](#-sql-queries)
11. [Key Insights](#-key-insights)
12. [Areas to Investigate](#-areas-to-investigate)
13. [How to Run](#-how-to-run)
14. [Limitations](#-limitations)
15. [Future Improvements](#-future-improvements)

---

## 📌 Project Overview

A bank needs a clear view of its loan portfolio: how much it lends, how much comes back, and how many loans fail. This project answers those questions with SQL queries and an interactive Power BI report.

| Item | Detail |
|---|---|
| Domain | Banking and finance |
| Records analysed | 38,576 loan applications |
| Total funded | $435.76M |
| Total received | $473.07M |
| Database | SQL Server |
| Visualisation | Power BI |
| Report pages | Summary, Overview, Details |

---

## ❓ Business Problem

The report is designed to answer:

- How many loan applications were received, in total and in the latest month?
- How much money was funded, and how much has been received back?
- What are the average interest rate and debt-to-income (DTI) ratio?
- How have these figures changed compared with the previous month?
- What percentage of loans are good, and what percentage are bad?
- How do loans differ by status?
- How does lending vary by month, state, term, employment length, purpose and home ownership?

---

## 🛠 Tools and Skills

| Tool | Used for |
|---|---|
| SQL Server (T-SQL) | Querying, aggregation and checking dashboard figures |
| Power BI Desktop | Data visualisation and interactive reporting |

**SQL concepts used**

- Aggregate functions: `COUNT`, `SUM`, `AVG`
- Conditional aggregation with `CASE WHEN`
- Filtering with `WHERE`
- Date functions: `MONTH`, `DATENAME`
- Grouping and sorting with `GROUP BY` and `ORDER BY`

**Power BI visuals used**

- KPI cards
- Donut charts
- Area chart
- Filled map
- Bar charts
- Treemap
- Tables
- Slicers

---

## 🔄 Project Workflow

1. Load the loan data into SQL Server as `bank_table`.
2. Calculate the core KPIs with SQL.
3. Analyse good and bad loans.
4. Summarise the data by status and by business dimension.
5. Build the Power BI report.
6. Compare the dashboard figures with the SQL results.

---

## 📂 Repository Structure

```
.
├── README.md
├── sql/
│   └── banksql.sql            # All analysis queries
├── dashboard/
│   └── finance_project.pdf    # PDF export of the Power BI report
└── images/
    ├── summary.png
    ├── overview.png
    └── details.png
```

---

## 🗃 Dataset

All queries run on one table, `bank_table`, with one row per loan.

| Column | Description |
|---|---|
| `id` | Unique loan application ID |
| `issue_date` | Date the loan was issued |
| `loan_status` | `Fully Paid`, `Current` or `Charged Off` |
| `loan_amount` | Amount funded to the borrower |
| `total_payment` | Amount received from the borrower |
| `int_rate` | Interest rate as a decimal (0.12 = 12%) |
| `installment` | Instalment amount |
| `dti` | Debt-to-income ratio as a decimal |
| `grade` | Loan grade |
| `term` | Repayment period (36 or 60 months) |
| `purpose` | Reason for taking the loan |
| `address_state` | Borrower's US state |
| `emp_length` | Borrower's length of employment |
| `home_ownership` | For example `RENT`, `MORTGAGE`, `OWN` |

> The raw dataset is not included in this repository.

---

## 📐 KPI Definitions

| KPI | Definition |
|---|---|
| Total Loan Applications | Count of loan IDs |
| Total Funded Amount | Sum of `loan_amount` |
| Total Amount Received | Sum of `total_payment` |
| Average Interest Rate | Average of `int_rate` × 100 |
| Average DTI | Average of `dti` × 100 |
| MTD (Month-to-Date) | Value for loans issued in December, the latest month analysed |
| PMTD (Previous Month-to-Date) | Value for loans issued in November |
| MoM (Month-over-Month) | `(MTD − PMTD) / PMTD × 100` |
| Good Loan | Status is `Fully Paid` or `Current` |
| Bad Loan | Status is `Charged Off` |

---

## 📊 Results

### Portfolio KPIs

| KPI | Total | MTD (Dec) | PMTD (Nov) | MoM change |
|---|---:|---:|---:|---:|
| Loan applications | 38,576 | 4,314 | 4,035 | +6.9% |
| Funded amount | $435,757,075 | $53,981,425 | $47,754,825 | +13.0% |
| Amount received | $473,070,933 | $58,074,380 | $50,132,030 | +15.8% |
| Average interest rate | 12.05% | 12.36% | 11.94% | +3.5% |
| Average DTI | 13.33% | 13.67% | 13.30% | +2.7% |

> For interest rate and DTI, MoM is the relative change. In percentage points, they rose by about 0.41 and 0.36.

### Good vs. Bad Loans

| Metric | Good loans | Bad loans |
|---|---:|---:|
| Share of applications | 86.18% | 13.82% |
| Applications | 33,243 | 5,333 |
| Funded amount | $370,224,850 | $65,532,225 |
| Amount received | $435,786,170 | $37,284,763 |
| Received as % of funded | 117.7% | 56.9% |
| Average funded per loan | $11,137 | $12,288 |

---

## 📈 Dashboard

### Common Elements

Each page has five KPI cards showing total, MTD and MoM values:

1. Total Loan Applications
2. Total Funded Amount
3. Total Amount Received
4. Average Interest Rate
5. Average DTI (13.3% on the unfiltered pages)

The side panel provides these controls:

| Control | Purpose |
|---|---|
| Select Measure | Chooses the measure to analyse |
| State | Filters by borrower state |
| Grade | Filters by loan grade |
| Purpose | Filters by loan purpose |

### Page 1: Summary

Focuses on loan quality.

- Good loan percentage, applications, funded amount and amount received
- Bad loan percentage, applications, funded amount and amount received
- Loan status table with totals, MTD amounts, average interest rate and DTI

![Summary page](images/summary.png)

> The screenshot above is filtered to **Purpose = credit card**.

**Loan status breakdown for credit card loans**

| Status | Applications | Funded | Received | MTD funded | MTD received | Avg. interest | Avg. DTI |
|---|---:|---:|---:|---:|---:|---:|---:|
| Fully Paid | 4,389 | $50,242,075 | $58,643,892 | $8,121,775 | $9,573,352 | 11.4% | 0.14 |
| Charged Off | 508 | $6,692,450 | $4,050,108 | $1,452,175 | $944,977 | 13.5% | 0.15 |
| Current | 101 | $1,950,650 | $2,520,084 | $708,700 | $932,616 | 15.5% | 0.17 |
| **Total** | **4,998** | **$58,885,175** | **$65,214,084** | **$10,282,650** | **$11,450,945** | **11.7%** | **0.15** |

### Page 2: Overview

Shows how lending is distributed.

| Visual | What it shows |
|---|---|
| Area chart | Loan applications by month |
| Filled map | Loan applications by state |
| Donut chart | Share of applications by term |
| Bar chart | Amount by employment length |
| Bar chart | Applications by loan purpose |
| Treemap | Applications by home ownership |

![Overview page](images/overview.png)

### Page 3: Details

A loan-level table for drilling into individual records: ID, purpose, home ownership, grade, issue date, funded amount, interest rate, instalment and amount received.

![Details page](images/details.png)

---

## 💻 SQL Queries

The original script is in [`sql/banksql.sql`](sql/banksql.sql). The queries below use the same logic, with tidied column names.

### 1. Preview the Data

```sql
SELECT * FROM bank_table;
```

### 2. Total Loan Applications

```sql
-- Total: 38,576
SELECT COUNT(id) AS total_applications FROM bank_table;

-- MTD: 4,314
SELECT COUNT(id) AS mtd_applications FROM bank_table
WHERE MONTH(issue_date) = 12;

-- PMTD: 4,035
SELECT COUNT(id) AS pmtd_applications FROM bank_table
WHERE MONTH(issue_date) = 11;
```

### 3. Total Funded Amount

```sql
-- Total: 435,757,075
SELECT SUM(loan_amount) AS total_funded_amount FROM bank_table;

-- MTD: 53,981,425
SELECT SUM(loan_amount) AS mtd_funded_amount FROM bank_table
WHERE MONTH(issue_date) = 12;

-- PMTD: 47,754,825
SELECT SUM(loan_amount) AS pmtd_funded_amount FROM bank_table
WHERE MONTH(issue_date) = 11;
```

### 4. Total Amount Received

```sql
-- Total: 473,070,933
SELECT SUM(total_payment) AS total_amount_received FROM bank_table;

-- MTD: 58,074,380
SELECT SUM(total_payment) AS mtd_amount_received FROM bank_table
WHERE MONTH(issue_date) = 12;

-- PMTD: 50,132,030
SELECT SUM(total_payment) AS pmtd_amount_received FROM bank_table
WHERE MONTH(issue_date) = 11;
```

### 5. Average Interest Rate

```sql
-- Total: 12.05
SELECT AVG(int_rate) * 100 AS avg_int_rate FROM bank_table;

-- MTD: 12.36
SELECT AVG(int_rate) * 100 AS mtd_avg_int_rate FROM bank_table
WHERE MONTH(issue_date) = 12;

-- PMTD: 11.94
SELECT AVG(int_rate) * 100 AS pmtd_avg_int_rate FROM bank_table
WHERE MONTH(issue_date) = 11;
```

### 6. Average DTI

```sql
-- Total: 13.33
SELECT AVG(dti) * 100 AS avg_dti FROM bank_table;

-- MTD: 13.67
SELECT AVG(dti) * 100 AS mtd_avg_dti FROM bank_table
WHERE MONTH(issue_date) = 12;

-- PMTD: 13.30
SELECT AVG(dti) * 100 AS pmtd_avg_dti FROM bank_table
WHERE MONTH(issue_date) = 11;
```

### 7. Good Loan Analysis

```sql
-- Percentage: 86.18
SELECT COUNT(CASE WHEN loan_status IN ('Fully Paid', 'Current') THEN id END) * 100.0
       / COUNT(id) AS good_loan_percentage
FROM bank_table;

-- Applications: 33,243
SELECT COUNT(id) AS good_loan_applications FROM bank_table
WHERE loan_status IN ('Fully Paid', 'Current');

-- Funded amount: 370,224,850
SELECT SUM(loan_amount) AS good_loan_funded_amount FROM bank_table
WHERE loan_status IN ('Fully Paid', 'Current');

-- Amount received: 435,786,170
SELECT SUM(total_payment) AS good_loan_amount_received FROM bank_table
WHERE loan_status IN ('Fully Paid', 'Current');
```

### 8. Bad Loan Analysis

```sql
-- Percentage: 13.82
SELECT COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100.0
       / COUNT(id) AS bad_loan_percentage
FROM bank_table;

-- Applications: 5,333
SELECT COUNT(id) AS bad_loan_applications FROM bank_table
WHERE loan_status = 'Charged Off';

-- Funded amount: 65,532,225
SELECT SUM(loan_amount) AS bad_loan_funded_amount FROM bank_table
WHERE loan_status = 'Charged Off';

-- Amount received: 37,284,763
SELECT SUM(total_payment) AS bad_loan_amount_received FROM bank_table
WHERE loan_status = 'Charged Off';
```

### 9. Loan Status Report

```sql
SELECT loan_status,
       COUNT(id)            AS loan_count,
       SUM(total_payment)   AS total_amount_received,
       SUM(loan_amount)     AS total_funded_amount,
       AVG(int_rate * 100)  AS interest_rate,
       AVG(dti * 100)       AS dti
FROM bank_table
GROUP BY loan_status;

-- Month-to-date by status
SELECT loan_status,
       SUM(total_payment) AS mtd_amount_received,
       SUM(loan_amount)   AS mtd_funded_amount
FROM bank_table
WHERE MONTH(issue_date) = 12
GROUP BY loan_status;
```

### 10. Monthly Report

```sql
SELECT MONTH(issue_date)           AS month_number,
       DATENAME(month, issue_date) AS month_name,
       COUNT(id)                   AS total_loan_applications,
       SUM(loan_amount)            AS total_funded_amount,
       SUM(total_payment)          AS total_amount_received
FROM bank_table
GROUP BY MONTH(issue_date), DATENAME(month, issue_date)
ORDER BY MONTH(issue_date);
```

### 11. State Report

```sql
SELECT address_state      AS state,
       COUNT(id)          AS total_applications,
       SUM(loan_amount)   AS total_funded_amount,
       SUM(total_payment) AS total_amount_received
FROM bank_table
GROUP BY address_state
ORDER BY address_state;
```

### 12. Term Report

```sql
SELECT term,
       COUNT(id)          AS total_applications,
       SUM(loan_amount)   AS total_funded_amount,
       SUM(total_payment) AS total_amount_received
FROM bank_table
GROUP BY term
ORDER BY term;
```

### 13. Employment Length Report

```sql
SELECT emp_length         AS employee_length,
       COUNT(id)          AS total_applications,
       SUM(loan_amount)   AS total_funded_amount,
       SUM(total_payment) AS total_amount_received
FROM bank_table
GROUP BY emp_length
ORDER BY emp_length;
```

### 14. Loan Purpose Report

```sql
SELECT purpose,
       COUNT(id)          AS total_applications,
       SUM(loan_amount)   AS total_funded_amount,
       SUM(total_payment) AS total_amount_received
FROM bank_table
GROUP BY purpose
ORDER BY purpose;
```

### 15. Home Ownership Report

```sql
SELECT home_ownership,
       COUNT(id)          AS total_applications,
       SUM(loan_amount)   AS total_funded_amount,
       SUM(total_payment) AS total_amount_received
FROM bank_table
GROUP BY home_ownership
ORDER BY home_ownership;
```

---

## 💡 Key Insights

### Growth
- December had 279 more applications than November (+6.9%).
- Funded amount rose by about $6.23M (+13.0%).
- Amount received rose by about $7.94M (+15.8%).
- The monthly chart shows December as the highest month and February as the lowest.

### Repayment and Risk
- The bank received $473.07M against $435.76M funded (108.6%).
- 13.8% of loans were charged off, representing 15.0% of the funded amount.
- Charged-off loans received about $28.25M less than was funded.
- The average charged-off loan ($12,288) was larger than the average good loan ($11,137).

### Loan Purpose

| Purpose | Applications | Share |
|---|---:|---:|
| Debt consolidation | 18,214 | 47.2% |
| Credit card | 4,998 | 13.0% |
| Other | 3,824 | 9.9% |
| Home improvement | 2,876 | 7.5% |
| Major purchase | 2,110 | 5.5% |
| Small business | 1,776 | 4.6% |
| Car | 1,497 | 3.9% |
| Wedding | 928 | 2.4% |
| Medical | 667 | 1.7% |

### Borrower Profile
- **Term:** 73.2% of applications are for 36 months and 26.8% for 60 months.
- **Home ownership:** about 18.4K applicants rent and 17.2K have a mortgage, together over 90%.
- **Employment length:** the 10+ years group has the largest dollar amount ($116.12M), followed by 2 years ($44.97M) and under 1 year ($44.21M).
- **Geography:** California has the darkest shading on the state map, indicating the most applications.

### Credit Card Segment
- 89.8% of credit card loans are good, compared with 86.2% for the whole portfolio.
- Their average interest rate is 11.7%, compared with 12.0% overall.
- Within this segment, charged-off loans had a higher average interest rate (13.5%) than fully paid loans (11.4%).

---

## 🔍 Areas to Investigate

These are suggested next steps rather than proven conclusions:

- Compare bad loan rates across grades, purposes and terms to find higher-risk groups.
- Check whether larger loans are charged off more often.
- Examine how interest rate and DTI relate to loan status across the full portfolio.
- Review whether lending is too concentrated in a few states or purposes.

---

## ▶️ How to Run

1. Clone the repository.
2. Create a database in SQL Server.
3. Import your loan data into a table named `bank_table` with the columns listed under Dataset.
4. Use a date type for `issue_date` and numeric types for amounts, `int_rate` and `dti`.
5. Open `sql/banksql.sql` in SQL Server Management Studio.
6. Highlight and run the queries one at a time.
7. Open `dashboard/finance_project.pdf` to view the report.

---

## ⚠️ Limitations

- MTD and PMTD are hard-coded as months 12 and 11.
- Month filters ignore the year, so the queries assume a single year of data.
- Status comparisons assume a case-insensitive collation, the usual SQL Server default.
- Amount received includes loans still in progress.
- Amount received minus funded amount is a cash comparison, not profit.
- The dashboard is shared as a static PDF, so it is not interactive in this repository.

---

## 🚀 Future Improvements

- Calculate the latest and previous months automatically.
- Add table creation and data import scripts.
- Add the Power BI `.pbix` file.
- Publish an interactive version of the dashboard.
- Add risk analysis by grade, purpose and state.

---

⭐ If you found this project useful, consider giving the repository a star.
