-- Part 2: Ad Hoc Analysis Queries

-- Scenario 1: Management wants to understand churn performance

-- Q1. Management wants a summary of total customers, active customers, inactive customers, churned customers, and churn rate.
SELECT
    COUNT(*) AS total_customers,

    SUM(IsActiveMember) AS active_customers,

    SUM(CASE
        WHEN IsActiveMember = 0 THEN 1
        ELSE 0
    END) AS inactive_customers,

    SUM(Exited) AS churned_customers,

    ROUND(AVG(Exited) * 100, 2) AS churn_rate

FROM bank_churn;

-- Q2. Which country contributes the highest number of churned customers?
SELECT
    Geography,
    COUNT(*) AS churned_customers

FROM bank_churn
WHERE Exited = 1
GROUP BY Geography
ORDER BY churned_customers DESC
LIMIT 1;

-- Q3. What percentage of total churn comes from each country?
SELECT
    Geography,
    COUNT(*) AS churned_customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM bank_churn
         WHERE Exited = 1),
        2
    ) AS contribution_to_churn

FROM bank_churn
WHERE Exited = 1
GROUP BY Geography
ORDER BY contribution_to_churn DESC;

-- Scenario 2: The retention team wants to identify high-risk customers

-- Q4. Identify customers who have a high-risk combination of characteristics: inactive membership, age above 40, and only one product.
SELECT
    CustomerId,
    Geography,
    Gender,
    Age,
    CreditScore,
    Balance,
    NumOfProducts,
    IsActiveMember

FROM bank_churn

WHERE Exited = 0
  AND IsActiveMember = 0
  AND Age > 40
  AND NumOfProducts = 1

ORDER BY Age DESC;
-- Note: This is a rule-based screening list, not a statistically validated churn prediction.

-- Q5. Identify customers who have a high account balance but have already exited.
SELECT
    CustomerId,
    Geography,
    Age,
    Balance,
    EstimatedSalary

FROM bank_churn

WHERE Exited = 1
  AND Balance > 100000

ORDER BY Balance DESC;

-- Q6. Find customers who have exited despite having a credit card and being active members.
SELECT
    CustomerId,
    Geography,
    Gender,
    Age,
    Balance,
    HasCrCard,
    IsActiveMember

FROM bank_churn

WHERE Exited = 1
  AND HasCrCard = 1
  AND IsActiveMember = 1;
-- This investigation can help the retention team understand why apparently engaged customers are still leaving.

-- Scenario 3: The marketing team wants customer segmentation

-- Q7. Which customer segments have the highest churn rate based on geography and gender?
SELECT
    Geography,
    Gender,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,

    ROUND(
        AVG(Exited) * 100,
        2
    ) AS churn_rate

FROM bank_churn

GROUP BY Geography, Gender

ORDER BY churn_rate DESC;

-- Q8. Find customers aged between 40 and 60 who have not exited.
SELECT
    CustomerId,
    Geography,
    Gender,
    Age,
    Balance,
    EstimatedSalary

FROM bank_churn

WHERE Age BETWEEN 40 AND 60
  AND Exited = 0

ORDER BY Age DESC;

-- Q9. Identify customers with high estimated salaries but zero account balance.
SELECT
    CustomerId,
    Geography,
    Age,
    Balance,
    EstimatedSalary

FROM bank_churn

WHERE EstimatedSalary > 100000
  AND Balance = 0

ORDER BY EstimatedSalary DESC;
-- The marketing team could investigate whether these customers represent an opportunity for deposit or savings products.

-- Scenario 4: The business team wants to investigate product usage

-- Q10. Which customers have more than two products and have exited?
SELECT
    CustomerId,
    Geography,
    Age,
    NumOfProducts,
    Balance

FROM bank_churn

WHERE NumOfProducts > 2
  AND Exited = 1

ORDER BY NumOfProducts DESC;

-- Q11. Compare the churn rate of customers using one product versus two products.
SELECT
    NumOfProducts,
    COUNT(*) AS total_customers,

    SUM(Exited) AS churned_customers,

    ROUND(
        AVG(Exited) * 100,
        2
    ) AS churn_rate

FROM bank_churn

WHERE NumOfProducts IN (1, 2)

GROUP BY NumOfProducts;

-- Q12. Which product usage segment has the highest number of retained customers?
SELECT
    NumOfProducts,
    COUNT(*) AS retained_customers

FROM bank_churn

WHERE Exited = 0

GROUP BY NumOfProducts

ORDER BY retained_customers DESC;

-- Scenario 5: Management wants a customer-level investigation

-- Q13. Retrieve the complete details of a particular customer using their CustomerId.
SELECT *
FROM bank_churn
WHERE CustomerId = 15634602;

-- Q14. Find the top 10 customers with the highest account balances.
SELECT
    CustomerId,
    Geography,
    Age,
    Balance,
    EstimatedSalary

FROM bank_churn

ORDER BY Balance DESC
LIMIT 10;

-- Q15. Find customers who have exited and have a credit score below 600.
SELECT
    CustomerId,
    Geography,
    CreditScore,
    Age,
    Balance

FROM bank_churn

WHERE Exited = 1
  AND CreditScore < 600

ORDER BY CreditScore ASC;

