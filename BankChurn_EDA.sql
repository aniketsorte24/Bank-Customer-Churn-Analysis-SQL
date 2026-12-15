-- Part 1: Exploratory Data Analysis (EDA)

-- 1. Data understanding and exploration

-- Q1. How many records and columns are present in the dataset?
SELECT
    COUNT(*) AS total_records
FROM bank_churn;

-- Q2. Display the first 10 customer records.
SELECT *
FROM bank_churn
LIMIT 10;

-- Q3. What is the distribution of customers across different geographical locations?
SELECT
    Geography,
    COUNT(*) AS total_customers
FROM bank_churn
GROUP BY Geography
ORDER BY total_customers DESC;

-- Q4. What are the different categories of customers based on gender?
SELECT
    Gender,
    COUNT(*) AS total_customers
FROM bank_churn
GROUP BY Gender;

-- 2. Data quality assessment

-- Q5. Are there any missing values in the dataset?
SELECT
    SUM(CASE WHEN CustomerId IS NULL THEN 1 ELSE 0 END) AS missing_customerid,
    SUM(CASE WHEN CreditScore IS NULL THEN 1 ELSE 0 END) AS missing_creditscore,
    SUM(CASE WHEN Geography IS NULL THEN 1 ELSE 0 END) AS missing_geography,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS missing_gender,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS missing_age,
    SUM(CASE WHEN Balance IS NULL THEN 1 ELSE 0 END) AS missing_balance,
    SUM(CASE WHEN EstimatedSalary IS NULL THEN 1 ELSE 0 END) AS missing_salary
FROM bank_churn;

-- Q6. Are there duplicate customer records?
SELECT
    CustomerId,
    COUNT(*) AS record_count
FROM bank_churn
GROUP BY CustomerId
HAVING COUNT(*) > 1;

-- Q7. Are there any invalid values in categorical columns?
SELECT DISTINCT Gender
FROM bank_churn;

SELECT DISTINCT Geography
FROM bank_churn;

SELECT DISTINCT Exited
FROM bank_churn;

SELECT DISTINCT IsActiveMember
FROM bank_churn;

SELECT DISTINCT HasCrCard
FROM bank_churn;

-- Q8. Are there any unusual values in numerical columns?
SELECT
    MIN(CreditScore) AS min_credit_score,
    MAX(CreditScore) AS max_credit_score,
    MIN(Age) AS min_age,
    MAX(Age) AS max_age,
    MIN(Tenure) AS min_tenure,
    MAX(Tenure) AS max_tenure,
    MIN(Balance) AS min_balance,
    MAX(Balance) AS max_balance,
    MIN(EstimatedSalary) AS min_salary,
    MAX(EstimatedSalary) AS max_salary
FROM bank_churn;

-- 3. Descriptive statistical analysis

-- Q9. What are the average, minimum, and maximum customer credit scores?
SELECT
    AVG(CreditScore) AS avg_credit_score,
    MIN(CreditScore) AS min_credit_score,
    MAX(CreditScore) AS max_credit_score
FROM bank_churn;

-- Q10. What is the average age of bank customers?
SELECT
    AVG(Age) AS average_age,
    MIN(Age) AS youngest_customer,
    MAX(Age) AS oldest_customer
FROM bank_churn;

-- Q11. What is the average account balance and estimated salary?
SELECT
    AVG(Balance) AS avg_balance,
    AVG(EstimatedSalary) AS avg_salary
FROM bank_churn;

-- Q12. How many customers have zero account balance?
SELECT
    COUNT(*) AS zero_balance_customers
FROM bank_churn
WHERE Balance = 0;

-- Q13. How are customers distributed according to the number of bank products they use?
SELECT
    NumOfProducts,
    COUNT(*) AS total_customers
FROM bank_churn
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

-- 4. Overall churn analysis

-- Q14. How many customers have exited and how many have stayed?
SELECT
    Exited,
    COUNT(*) AS total_customers
FROM bank_churn
GROUP BY Exited;

-- Q15. What is the overall customer churn rate?
SELECT
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,

    ROUND(
        SUM(Exited) * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM bank_churn;

-- Q16. What percentage of customers have stayed with the bank?
SELECT
    ROUND(
        SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS retention_rate
FROM bank_churn;

-- 5. Customer segmentation analysis

-- Q17. What is the churn rate across different countries?
SELECT
    Geography,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,

    ROUND(
        SUM(Exited) * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM bank_churn
GROUP BY Geography
ORDER BY churn_rate DESC;

-- Q18. Which gender has a higher customer churn rate?
SELECT
    Gender,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,

    ROUND(
        AVG(Exited) * 100,
        2
    ) AS churn_rate

FROM bank_churn
GROUP BY Gender
ORDER BY churn_rate DESC;

-- Q19. Does customer activity influence churn?
SELECT
    IsActiveMember,
    COUNT(*) AS total_customers,

    SUM(Exited) AS churned_customers,

    ROUND(
        AVG(Exited) * 100,
        2
    ) AS churn_rate

FROM bank_churn
GROUP BY IsActiveMember;

-- Q20. Does having a credit card influence customer churn?
SELECT
    HasCrCard,
    COUNT(*) AS total_customers,

    ROUND(
        AVG(Exited) * 100,
        2
    ) AS churn_rate

FROM bank_churn
GROUP BY HasCrCard;

-- Q21. How does the number of products used by customers relate to churn?
SELECT
    NumOfProducts,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,

    ROUND(
        AVG(Exited) * 100,
        2
    ) AS churn_rate

FROM bank_churn
GROUP BY NumOfProducts
ORDER BY churn_rate DESC;

-- 6. Age and tenure analysis

-- Q22. Which age groups have the highest churn rate?
SELECT
    CASE
        WHEN Age <= 25 THEN 'Below 26'
        WHEN Age <= 35 THEN '26-35'
        WHEN Age <= 45 THEN '36-45'
        WHEN Age <= 55 THEN '46-55'
        WHEN Age <= 65 THEN '56-65'
        ELSE 'Above 65'
    END AS age_group,

    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,

    ROUND(AVG(Exited) * 100, 2) AS churn_rate

FROM bank_churn
GROUP BY age_group
ORDER BY churn_rate DESC;

-- Q23. Does customer tenure have an association with churn?
SELECT
    Tenure,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,

    ROUND(
        AVG(Exited) * 100,
        2
    ) AS churn_rate

FROM bank_churn
GROUP BY Tenure
ORDER BY Tenure;

-- Q24. What is the churn rate among customers with different account balances?
SELECT
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance <= 50000 THEN '0-50K'
        WHEN Balance <= 100000 THEN '50K-100K'
        WHEN Balance <= 150000 THEN '100K-150K'
        ELSE 'Above 150K'
    END AS balance_segment,

    COUNT(*) AS total_customers,

    ROUND(
        AVG(Exited) * 100,
        2
    ) AS churn_rate

FROM bank_churn
GROUP BY balance_segment
ORDER BY churn_rate DESC;



























































































































