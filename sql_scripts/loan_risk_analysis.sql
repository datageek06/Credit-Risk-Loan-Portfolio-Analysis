SELECT * FROM loan_applications;

SELECT COUNT(*) from loan_applications;

-- 1) Loan base on employment status
SELECT
    EmploymentStatus,
    COUNT(*) AS TotalApplications,
    SUM(LoanApproved) AS TotalApproved,
    (SUM(LoanApproved) / COUNT(*)) AS ApprovalRate
FROM
    loan_applications
GROUP BY
    EmploymentStatus
ORDER BY
    ApprovalRate DESC;

-- 2) Create Risk Buckets based on Credit Score for better segmentation in Power BI
select
    case
        when CreditScore >= 650 then 'A. Excellent'
        when CreditScore >= 500 then 'B. Good'
        when CreditScore >= 400 then 'C. Fair'
        else 'D. Bad'
    end as CreditScoreBucket,
    Round(AVG(LoanAmount), 0) AS AverageLoanAmount,
    Round(AVG(RiskScore), 1) AS AverageRiskScore,
    Round((SUM(LoanApproved) * 100 / COUNT(*)), 1) AS ApprovalRate
from loan_applications
group by CreditScoreBucket
order by CreditScoreBucket;

-- 3) Analyze Debt-to-Income (DTI) impact on approval, categorizing DTI into Tiers
SELECT
    CASE
        WHEN DebtToIncomeRatio < 0.20 THEN 'Low DTI (<20%)'
        WHEN DebtToIncomeRatio < 0.40 THEN 'Moderate DTI (20-40%)'
        ELSE 'High DTI (>40%)'
        END AS DTITier,
    AVG(AnnualIncome) AS AvgApplicantIncome,
    AVG(InterestRate) AS AvgInterestRate,
    SUM(LoanApproved) AS TotalApproved
FROM
    loan_applications
GROUP BY
    DTITier
ORDER BY
    TotalApproved DESC;

-- 4) Identify the top 5 loan purposes by total loan volume and approval rate
SELECT
    LoanPurpose,
    COUNT(*) AS TotalApplications,
    SUM(LoanAmount) AS TotalLoanVolume,
    (SUM(LoanApproved) / COUNT(*)) AS ApprovalRate
FROM
    loan_applications
GROUP BY
    LoanPurpose
ORDER BY
    TotalLoanVolume DESC
LIMIT 5;

-- 5) Calculate the total net worth of applicants by Home Ownership Status
SELECT
    HomeOwnershipStatus,
    SUM(NetWorth) AS TotalNetWorth,
    AVG(NetWorth) AS AvgNetWorthPerApplicant
FROM
    loan_applications
GROUP BY
    HomeOwnershipStatus;

-- 6) Analyze Default Rate based on Bankruptcy History and Length of Credit History
SELECT
    CASE
        WHEN LengthOfCreditHistory < 5 THEN 'Short History (<5 yrs)'
        WHEN LengthOfCreditHistory >= 10 THEN 'Long History (10+ yrs)'
        ELSE 'Medium History (5-10 yrs)'
        END AS CreditLengthBucket,
    BankruptcyHistory,
    COUNT(*) AS TotalApplicants,
    SUM(PreviousLoanDefaults) AS TotalDefaults,
    (SUM(PreviousLoanDefaults) * 100.0 / COUNT(*)) AS DefaultRatePercent
FROM
    loan_applications
GROUP BY
    CreditLengthBucket, BankruptcyHistory
ORDER BY
    CreditLengthBucket, BankruptcyHistory DESC;


-- 7) Compare Average Interest Rate and Default Rate by Job Tenure
SELECT
    CASE
        WHEN JobTenure < 1 THEN 'New Job (<1 yr)'
        WHEN JobTenure < 5 THEN 'Stable Job (1-5 yrs)'
        ELSE 'Long Tenure (5+ yrs)'
        END AS JobStabilityBucket,
    AVG(InterestRate) AS AvgInterestRate,
    (SUM(PreviousLoanDefaults) * 100.0 / COUNT(*)) AS DefaultRatePercent,
    AVG(LoanAmount) AS AvgLoanAmount
FROM
    loan_applications
GROUP BY
    JobStabilityBucket
ORDER BY
    DefaultRatePercent DESC;

-- 8)
SELECT
    CONCAT(YEAR(ApplicationDate), ' Q', QUARTER(ApplicationDate)) AS QuarterlyPeriod,
    COUNT(*) AS TotalApplications,
    SUM(PreviousLoanDefaults) AS TotalDefaults,
    (SUM(PreviousLoanDefaults) * 100.0 / COUNT(*)) AS DefaultRatePercent
FROM
    loan_applications
GROUP BY QuarterlyPeriod
ORDER BY QuarterlyPeriod desc;