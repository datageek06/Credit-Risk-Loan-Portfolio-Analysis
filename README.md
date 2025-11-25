# Credit Risk & Loan Portfolio Analysis

![Power BI Dashboard](dashboards/dashboard_screenshot.png)

## 📌 Project Overview
This project analyzes a dataset of loan applications to assess portfolio quality, segment borrower risk, and identify key drivers of loan default. The goal was to simulate the responsibilities of a **Credit Risk Analyst** by transforming raw data into actionable insights regarding "Problem Loans" and creditworthiness.

Using **SQL** for data manipulation and **Power BI** for visualization, this project highlights the correlation between applicant stability (employment, bankruptcy history) and repayment performance.

## 🛠 Tools Used
* **SQL:** Complex querying, risk bucketing (CASE statements), aggregation, and time-series analysis.
* **Power BI:** Interactive dashboarding, DAX measures, and visual storytelling.
* **Data Analysis:** Risk segmentation, Debt-to-Income (DTI) calculation, and default rate tracking.

## 🔍 Key Analytical Insights (SQL Logic)
The analysis focused on answering critical risk management questions:

### 1. Risk Segmentation & Credit Scoring
I created custom risk buckets based on Credit Scores (`Excellent` to `Bad`) to correlate creditworthiness with Approval Rates.
* *Insight:* Applicants in the "Bad" tier (<500) showed significantly higher risk, yet specific sub-segments maintained acceptable repayment behaviors.

### 2. Default Rate Analysis (NPL Indicators)
Specifically tailored for **Problem Loan Management**, I analyzed the `PreviousLoanDefaults` metric against:
* **Bankruptcy History:** Measuring how past insolvency affects current default probabilities.
* **Job Tenure:** Comparing "New Job" (<1 yr) vs. "Stable Job" (>5 yrs) applicants to see if stability reduces default risk.
* **Credit History Length:** Assessing if a longer credit history correlates with lower delinquency.

### 3. Debt-to-Income (DTI) Tiers
Categorized applicants into Low (<20%), Moderate (20-40%), and High (>40%) DTI tiers to assess affordability. High DTI applicants were flagged as higher risk despite high income levels.

### 4. Temporal Trends (Quarterly Analysis)
Analyzed loan volume and default rates over quarterly periods (`YEAR-QUARTER`) to identify seasonal trends in loan origination and delinquency spikes.

## 📊 Dashboard Features
The Power BI Dashboard provides an executive summary including:
* **Total Funded Amount vs. Received Amount** (Portfolio Liquidity).
* **Average Interest Rates** across different loan grades.
* **Good Loan vs. Bad Loan percentages** to monitor the Non-Performing Loan (NPL) ratio.
* **Grid View:** Detailed breakdown of individual loan applications for granular review.

## 💻 How to Use
1.  **SQL Analysis:** Run the scripts in `sql_scripts/loan_risk_analysis.sql` to reproduce the risk metrics.
2.  **Dashboard:** Open `dashboards/Bank_Loan_Report.pbix` to interact with the visualizations.

## 🚀 Future Improvements
* **Predictive Modeling:** Implement a logistic regression model in Python to predict the probability of default (PD).
* **Vintage Analysis:** Create a vintage curve to track how loan cohorts perform over time after origination.
