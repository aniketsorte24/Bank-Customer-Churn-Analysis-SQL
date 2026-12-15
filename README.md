# 🏦 Bank Customer Churn Analysis | SQL

## 📌 Project Overview

Customer churn is a major challenge for banks because losing existing customers can affect revenue, profitability, and long-term business growth.

In this project, I performed an exploratory data analysis (EDA) and ad hoc business analysis using SQL to understand customer churn patterns, identify customer segments with higher churn rates, and investigate the factors associated with customer attrition.

The objective was to transform raw customer data into meaningful business insights that could help the bank improve customer retention and make data-driven decisions.

## 🎯 Business Objectives

- Understand the overall customer churn and retention rate.
- Explore customer demographics and account characteristics.
- Identify customer segments with higher churn rates.
- Investigate the relationship between customer activity, product usage, and churn.
- Identify potentially high-risk customer segments.
- Answer business-specific questions through ad hoc SQL analysis.
- Provide actionable recommendations to improve customer retention.

## 📂 Dataset Description

The dataset contains information about 10,000 bank customers with 13 columns.

| Column | Description |
|---|---|
| CustomerId | Unique customer identifier |
| Surname | Customer surname |
| CreditScore | Customer's credit score |
| Geography | Customer's country |
| Gender | Customer gender |
| Age | Customer age |
| Tenure | Number of years with the bank |
| Balance | Customer's account balance |
| NumOfProducts | Number of bank products used |
| HasCrCard | Whether the customer owns a credit card |
| IsActiveMember | Whether the customer is an active member |
| EstimatedSalary | Estimated customer salary |
| Exited | Whether the customer has left the bank (1 = Yes, 0 = No) |

**Dataset size:** 10,000 records and 13 columns.

## 🛠️ Tools & Technologies

- **SQL (MySQL):** Data exploration, data quality checks, EDA, customer segmentation, and ad hoc analysis.
- **MySQL Workbench:** SQL query development and execution.
- **Microsoft Power BI:** Business intelligence and visualization (for the dashboard component).

## 🔍 Analysis Performed

### 1. Data Exploration & Quality Assessment

- Explored dataset structure and customer records.
- Checked for missing values and duplicate customer IDs.
- Examined distinct values in categorical columns.
- Identified numerical ranges and unusual values.
- Reviewed customer distributions across geography and gender.

### 2. Exploratory Data Analysis (EDA)

Performed descriptive and diagnostic analysis to understand customer behaviour.

**Customer Demographics**
- Customer distribution by geography and gender.
- Age distribution and age-group segmentation.

**Financial Analysis**
- Average, minimum, and maximum credit scores.
- Customer account balance analysis.
- Estimated salary distribution.
- Identification of customers with zero account balance.

**Customer Behaviour Analysis**
- Customer distribution by tenure.
- Product usage patterns.
- Credit card ownership.
- Active versus inactive customer distribution.

**Churn Analysis**
- Overall churn and retention rates.
- Geography-wise churn analysis.
- Gender-wise churn analysis.
- Age-group-wise churn analysis.
- Product-wise churn analysis.
- Tenure-wise churn analysis.
- Churn comparison between active and inactive customers.
- Account balance segmentation and churn analysis.

### 3. Ad Hoc Business Analysis

Translated business questions into SQL queries to investigate specific customer retention problems.

| Business Area | Business Questions |
|---|---|
| Churn Performance | What is the overall churn rate? |
| Geographic Analysis | Which country contributes the highest number of churned customers? |
| Customer Retention | Which customer segments have higher churn rates? |
| Risk Identification | Which inactive customers may require retention attention? |
| Financial Analysis | Which high-balance customers have exited? |
| Product Analysis | How does the number of products relate to customer churn? |
| Customer Engagement | Why are some active customers still leaving? |
| Customer Profiling | Which customer segments have high salaries but zero account balance? |

## 📊 Key Insights & Findings

The following insights were identified from the analysis:

**1. Overall Customer Churn**
- Total customers: 10,000
- Churned customers: 2,037
- Retained customers: 7,963
- Overall churn rate: 20.37%
- Retention rate: 79.63%

**2. Geography-wise Churn**
- Germany has the highest churn rate at approximately 32.44%.
- France has a churn rate of approximately 16.15%.
- Spain has a churn rate of approximately 16.67%.

**Insight:** German customers show considerably higher churn compared with customers in France and Spain.

**3. Age-wise Churn**
- Customers aged 46–55 have the highest churn rate at approximately 50.57%.
- Customers aged 56–65 have a churn rate of approximately 48.32%.
- Younger customers generally have lower churn rates.

**Insight:** Middle-aged and older customer segments, particularly those aged 46–65, require further investigation.

**4. Product-wise Churn**
- Customers using one product have a churn rate of approximately 27.71%.
- Customers using two products have a churn rate of approximately 7.58%.
- Customers using three products have a churn rate of approximately 82.71%.
- All 60 customers using four products have exited.

**Insight:** Churn is particularly high among customers using three or four products. The four-product segment is small, so this result should be interpreted cautiously.

**5. Customer Activity**
- Inactive customers have a churn rate of approximately 26.85%.
- Active customers have a churn rate of approximately 14.27%.

**Insight:** Inactive customers are more likely to leave the bank, highlighting the importance of customer engagement and relationship management.

**6. Gender-wise Churn**
- Female customers have a churn rate of approximately 25.07%.
- Male customers have a churn rate of approximately 16.46%.

**Insight:** Female customers show a higher churn rate in this dataset, making this segment worth investigating further.

## 💡 Business Recommendations

Based on the analytical findings, the following actions could help the bank improve customer retention:

1. **Focus on Germany:** Investigate customer satisfaction, service quality, pricing, and product offerings in the German market.

2. **Improve Customer Engagement:** Introduce personalized communication, loyalty initiatives, and engagement campaigns for inactive customers.

3. **Target High-Churn Age Groups:** Investigate the needs and expectations of customers aged 46–65 and develop relevant retention strategies.

4. **Investigate Product Usage:** Examine why customers using three or four products have such high churn rates before making product-related decisions.

5. **Personalized Retention Strategies:** Explore the differences in customer behaviour across gender and geographical segments to identify opportunities for more relevant customer experiences.

6. **Monitor High-Value Customers:** Pay particular attention to customers with high account balances who have exited, and investigate potential service or relationship issues.

## 🧠 SQL Concepts & Skills Demonstrated

- SELECT, WHERE, ORDER BY, LIMIT
- Aggregate Functions: COUNT(), SUM(), AVG(), MIN(), MAX()
- GROUP BY and HAVING
- CASE WHEN statements
- Conditional Aggregation
- Subqueries
- DISTINCT
- NULL and Duplicate Checks
- Data Segmentation
- Percentage and Churn Rate Calculations
- Business Question Solving
- Analytical Thinking and Insight Generation

## 📁 Project Structure

```text
Bank-Customer-Churn-Analysis/
│
├── Data/
│   └── Bank_Churn.csv
│
├── SQL/
│   ├── 01_Data_Exploration.sql
│   ├── 02_Data_Quality_Checks.sql
│   ├── 03_Exploratory_Data_Analysis.sql
│   ├── 04_Ad_Hoc_Analysis.sql
│   └── 05_Business_Insights.sql
│
├── PowerBI/
│   └── Bank_Churn_Dashboard.pbix
│
└── README.md
```

## ⚠️ Project Limitations

- The dataset is a customer-level snapshot and does not contain transaction dates or churn dates. Therefore, time-based churn trends and customer cohort analysis cannot be established from this dataset alone.
- The analysis identifies associations between customer attributes and churn, not proven causal relationships.
- High-risk customer identification through SQL filters is rule-based analysis, not a predictive machine learning model.

## 🚀 Conclusion

This project demonstrates how SQL can be used to explore customer data, investigate business problems, identify churn patterns, and generate actionable insights.

By combining exploratory data analysis with ad hoc business analysis, I developed a better understanding of how a Data Analyst can support customer retention strategies and help businesses make informed decisions.

The project strengthened my skills in SQL, data analysis, customer segmentation, problem-solving, and business-oriented analytical thinking.
