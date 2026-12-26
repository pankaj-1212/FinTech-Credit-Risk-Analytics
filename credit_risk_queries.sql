USE credit_risk_db;

-- 1. Check Total Imported Rows
SELECT COUNT(*) AS total_rows FROM loan_applications;

-- 2. Portfolio Summary: Total Exposure & Default Rate %
SELECT 
    COUNT(*) AS total_applications,
    SUM(loan_amnt) AS total_loan_exposure,
    SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) AS total_defaults,
    ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM loan_applications;

-- 3. Default Rate & Interest Rate by Loan Intent (Business Purpose)
SELECT 
    loan_intent,
    COUNT(*) AS total_loans,
    ROUND(AVG(loan_amnt), 0) AS avg_loan_amount,
    ROUND(AVG(loan_int_rate), 2) AS avg_interest_rate,
    ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM loan_applications
GROUP BY loan_intent
ORDER BY default_rate_pct DESC;

-- 4. Advanced SQL (CTE + Window Function): Top 3 Riskiest Loan Purposes per Home Ownership
WITH RiskRanking AS (
    SELECT 
        person_home_ownership,
        loan_intent,
        COUNT(*) AS loan_count,
        ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct,
        DENSE_RANK() OVER (
            PARTITION BY person_home_ownership 
            ORDER BY AVG(loan_status) DESC
        ) AS risk_rank
    FROM loan_applications
    GROUP BY person_home_ownership, loan_intent
)
SELECT * FROM RiskRanking
WHERE risk_rank <= 3;