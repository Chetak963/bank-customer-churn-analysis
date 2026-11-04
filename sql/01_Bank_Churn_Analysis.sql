-- BANK CUSTOMER CHURN ANALYSIS

USE BankChurnAnalysis;
GO

-- 1. Overall Customer Churn
-- Business question: How many customers have left the bank, how many are still with the bank, and what is the overall churn rate?

SELECT
    COUNT(*) AS TotalCustomers,
    SUM(
        CASE
            WHEN Exited = 1 THEN 1
            ELSE 0
        END
    ) AS ChurnedCustomers,
    SUM(
        CASE
            WHEN Exited = 0 THEN 1
            ELSE 0
        END
    ) AS RetainedCustomers,
    ROUND(
        SUM(
            CASE
                WHEN Exited = 1 THEN 1.0
                ELSE 0
            END
        ) / COUNT(*) * 100,
        2
    ) AS ChurnRate,
    ROUND(
        SUM(
            CASE
                WHEN Exited = 0 THEN 1.0
                ELSE 0
            END
        ) / COUNT(*) * 100,
        2
    ) AS RetentionRate
FROM dbo.BankChurn;

-- 2. Churn by Geography
-- Business question: Which country has the highest customer churn rate?

SELECT
    Geography,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Exited AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Exited AS FLOAT)) / COUNT(*) * 100,
        2
    ) AS ChurnRate
FROM dbo.BankChurn
GROUP BY
    Geography
ORDER BY ChurnRate DESC;

-- 3. Churn by Age Group
-- Business question: Which age group is more likely to leave the bank?

SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25  THEN '18-25'
        WHEN Age BETWEEN 26 AND 35  THEN '26-35'
        WHEN Age BETWEEN 36 AND 45  THEN '36-45'
        WHEN Age BETWEEN 46 AND 55  THEN '46-55'
        WHEN Age BETWEEN 56 AND 65  THEN '56-65'
        WHEN Age >= 66 THEN '66+'
    END AS AgeGroup,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Exited AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Exited AS FLOAT)) / COUNT(*) * 100,
        2
    ) AS ChurnRate
FROM dbo.BankChurn
WHERE
    Age IS NOT NULL
GROUP BY
    CASE
        WHEN Age BETWEEN 18 AND 25  THEN '18-25'
        WHEN Age BETWEEN 26 AND 35  THEN '26-35'
        WHEN Age BETWEEN 36 AND 45  THEN '36-45'
        WHEN Age BETWEEN 46 AND 55  THEN '46-55'
        WHEN Age BETWEEN 56 AND 65  THEN '56-65'
        WHEN Age >= 66 THEN '66+'
    END
ORDER BY ChurnRate DESC;

-- 4. Churn by Number of Bank Products
-- Business question: Does the number of products a customer holds relate to customer churn?

SELECT
    NumOfProducts,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Exited AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Exited AS FLOAT)) / COUNT(*) * 100,
        2
    ) AS ChurnRate
FROM dbo.BankChurn
GROUP BY
    NumOfProducts
ORDER BY NumOfProducts;

-- 5. Churn by Active Membership
-- Business question: Are inactive customers more likely to leave the bank?

SELECT
    IsActiveMember,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Exited AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Exited AS FLOAT)) / COUNT(*) * 100,
        2
    ) AS ChurnRate
FROM dbo.BankChurn
GROUP BY
    IsActiveMember
ORDER BY IsActiveMember;

-- 6. Churn by Credit Score
-- Business question: Does credit score relate to customer churn?

SELECT
    CASE
        WHEN CreditScore < 580 THEN 'Poor'
        WHEN CreditScore BETWEEN 580 AND 669  THEN 'Fair'
        WHEN CreditScore BETWEEN 670 AND 739  THEN 'Good'
        WHEN CreditScore BETWEEN 740 AND 799  THEN 'Very Good'
        ELSE 'Excellent'
    END AS CreditScoreGroup,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Exited AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Exited AS FLOAT)) / COUNT(*) * 100,
        2
    ) AS ChurnRate
FROM dbo.BankChurn
GROUP BY
    CASE
        WHEN CreditScore < 580 THEN 'Poor'
        WHEN CreditScore BETWEEN 580 AND 669  THEN 'Fair'
        WHEN CreditScore BETWEEN 670 AND 739  THEN 'Good'
        WHEN CreditScore BETWEEN 740 AND 799  THEN 'Very Good'
        ELSE 'Excellent'
    END
ORDER BY ChurnRate DESC;

-- 7. Churn by Tenure
-- Business question: Does the length of a customer's relationship with the bank affect churn?

SELECT
    CASE
        WHEN Tenure IS NULL THEN 'Unknown'
        WHEN Tenure BETWEEN 0 AND 2  THEN 'New (0-2)'
        WHEN Tenure BETWEEN 3 AND 5  THEN 'Medium (3-5)'
        WHEN Tenure BETWEEN 6 AND 8  THEN 'Long-term (6-8)'
        WHEN Tenure BETWEEN 9 AND 10  THEN 'Very long-term (9-10)'
    END AS TenureGroup,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Exited AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Exited AS FLOAT)) / COUNT(*) * 100,
        2
    ) AS ChurnRate
FROM dbo.BankChurn
GROUP BY
    CASE
        WHEN Tenure IS NULL THEN 'Unknown'
        WHEN Tenure BETWEEN 0 AND 2  THEN 'New (0-2)'
        WHEN Tenure BETWEEN 3 AND 5  THEN 'Medium (3-5)'
        WHEN Tenure BETWEEN 6 AND 8  THEN 'Long-term (6-8)'
        WHEN Tenure BETWEEN 9 AND 10  THEN 'Very long-term (9-10)'
    END
ORDER BY ChurnRate DESC;

-- 8. Churn by Gender
-- Business question: Is there a difference in churn between male and female customers?

SELECT
    Gender,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Exited AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Exited AS FLOAT)) / COUNT(*) * 100,
        2
    ) AS ChurnRate
FROM dbo.BankChurn
GROUP BY
    Gender
ORDER BY ChurnRate DESC;

-- 9. Churn by Account Balance
-- Business question: Are customers with zero account balances more likely to leave?

SELECT
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        ELSE 'Positive Balance'
    END AS BalanceGroup,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Exited AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Exited AS FLOAT)) / COUNT(*) * 100,
        2
    ) AS ChurnRate
FROM dbo.BankChurn
GROUP BY
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        ELSE 'Positive Balance'
    END
ORDER BY ChurnRate DESC;

-- 10. Churn by Credit Card Ownership
-- Business question: Are customers without a credit card more likely to leave?

SELECT
    HasCrCard,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Exited AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Exited AS FLOAT)) / COUNT(*) * 100,
        2
    ) AS ChurnRate
FROM dbo.BankChurn
GROUP BY
    HasCrCard
ORDER BY ChurnRate DESC;

-- 11. Churn by Salary Group
-- Business question: Does estimated salary relate to customer churn?

SELECT
    CASE
        WHEN EstimatedSalary < 50000 THEN 'Below 50K'
        WHEN EstimatedSalary BETWEEN 50000 AND 100000  THEN '50K-100K'
        ELSE 'Above 100K'
    END AS SalaryGroup,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Exited AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Exited AS FLOAT)) / COUNT(*) * 100,
        2
    ) AS ChurnRate
FROM dbo.BankChurn
WHERE
    EstimatedSalary IS NOT NULL
GROUP BY
    CASE
        WHEN EstimatedSalary < 50000 THEN 'Below 50K'
        WHEN EstimatedSalary BETWEEN 50000 AND 100000  THEN '50K-100K'
        ELSE 'Above 100K'
    END
ORDER BY ChurnRate DESC;

-- 12. Churn by Geography and Gender
-- Business question: Does customer churn differ between male and female customers across different countries?

SELECT
    Geography,
    Gender,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Exited AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Exited AS FLOAT)) / COUNT(*) * 100,
        2
    ) AS ChurnRate
FROM dbo.BankChurn
GROUP BY
    Geography,
    Gender
ORDER BY Geography, ChurnRate DESC;

-- 13. Churn by Age Group and Geography
-- Business question: Which age groups in each country have the highest customer churn?

SELECT
    Geography,
    CASE
        WHEN Age BETWEEN 18 AND 25  THEN '18-25'
        WHEN Age BETWEEN 26 AND 35  THEN '26-35'
        WHEN Age BETWEEN 36 AND 45  THEN '36-45'
        WHEN Age BETWEEN 46 AND 55  THEN '46-55'
        WHEN Age BETWEEN 56 AND 65  THEN '56-65'
        WHEN Age >= 66 THEN '66+'
    END AS AgeGroup,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Exited AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Exited AS FLOAT)) / COUNT(*) * 100,
        2
    ) AS ChurnRate
FROM dbo.BankChurn
WHERE
    Age IS NOT NULL
GROUP BY
    Geography,
    CASE
        WHEN Age BETWEEN 18 AND 25  THEN '18-25'
        WHEN Age BETWEEN 26 AND 35  THEN '26-35'
        WHEN Age BETWEEN 36 AND 45  THEN '36-45'
        WHEN Age BETWEEN 46 AND 55  THEN '46-55'
        WHEN Age BETWEEN 56 AND 65  THEN '56-65'
        WHEN Age >= 66 THEN '66+'
    END
ORDER BY Geography, ChurnRate DESC;