# 📊 Customer Churn & Retention Analytics

### Turning Customer Data into Business Insights with Python & MySQL

\<p align="center">   \<img src="[https://img.shields.io/badge/Python-Data%20Analysis-blue?logo=python](https://img.shields.io/badge/Python-Data%20Analysis-blue?logo=python)" />   \<img src="[https://img.shields.io/badge/MySQL-Database-orange?logo=mysql](https://img.shields.io/badge/MySQL-Database-orange?logo=mysql)" />   \<img src="[https://img.shields.io/badge/Pandas-Data%20Cleaning-150458?logo=pandas](https://img.shields.io/badge/Pandas-Data%20Cleaning-150458?logo=pandas)" />   \<img src="[https://img.shields.io/badge/Status-Completed-success](https://img.shields.io/badge/Status-Completed-success)" /> \</p>

---

## 🚀 Project Overview

**Why do customers leave, and what can businesses do to retain them?**

Customer churn is one of the biggest challenges faced by subscription-based businesses. Losing customers directly impacts business growth and revenue.

In this project, I analysed **7,043 telecom customer records** using Python and MySQL to uncover customer churn patterns, understand retention behaviour, and identify customer segments that require attention.

The goal is simple: **Transform raw customer data into meaningful business decisions.**

---

## 🎯 Project Objectives

- 🔍 Understand customer churn and retention patterns.
- 📉 Identify customer segments with high churn rates.
- 💳 Analyse churn behaviour across payment methods.
- 📑 Compare different contract types.
- 💰 Understand customer spending behaviour.
- 👥 Identify high-value and short-tenure customers.
- 💡 Generate actionable business recommendations.

---

## 🛠️ Tech Stack

| Technology          | Purpose                    |
| ------------------- | -------------------------- |
| 🐍 Python           | Data analysis and cleaning |
| 🐼 Pandas           | Data manipulation          |
| 🔢 NumPy            | Numerical operations       |
| 📊 Matplotlib       | Data visualization         |
| 🎨 Seaborn          | Statistical visualization  |
| 🗄️ MySQL           | SQL business analysis      |
| 📓 Jupyter Notebook | Development environment    |
| 🐙 GitHub           | Project documentation      |

---

## 🔄 Project Workflow

```text
        📂 Raw Dataset
              |
              ▼
       🐍 Python (Pandas)
              |
              ▼
       🔍 Exploratory Data Analysis
              |
              ▼
          🧹 Data Cleaning
              |
              ▼
        📁 Cleaned CSV File
              |
              ▼
          🗄️ MySQL
              |
              ▼
       💻 SQL Business Analysis
              |
              ▼
       📊 Business Insights
              |
              ▼
       💡 Retention Strategies
```

---

## 📁 Dataset Overview

**Dataset:** IBM Telco Customer Churn

| Dataset Information | Details |
| ------------------- | ------: |
| Total Customers     |   7,043 |
| Total Columns       |      21 |
| Churned Customers   |   1,869 |
| Retained Customers  |   5,174 |
| Overall Churn Rate  |  26.54% |

### Important Features

- Customer Information: Gender, SeniorCitizen, Partner, Dependents
- Account Information: Tenure, Contract, PaperlessBilling
- Service Information: InternetService, OnlineSecurity, TechSupport
- Financial Information: MonthlyCharges, TotalCharges
- Target Variable: Churn

---

## 📈 Key Business Findings

### 1. Customer Churn Overview

| Metric             | Result |
| ------------------ | -----: |
| Total Customers    |  7,043 |
| Churned Customers  |  1,869 |
| Overall Churn Rate | 26.54% |

### 2. Churn by Contract Type

| Contract       | Churn Rate |
| -------------- | ---------: |
| Month-to-month |     42.71% |
| One year       |     11.27% |
| Two year       |      2.83% |

💡 **Insight:** Month-to-month customers show a significantly higher churn rate than customers with longer contracts.

### 3. Churn by Tenure

| Customer Segment  | Churn Rate |
| ----------------- | ---------: |
| New Customers     |     48.28% |
| Regular Customers |     25.95% |
| Loyal Customers   |     11.93% |

💡 **Insight:** Customer churn is highest during the first year. Improving onboarding and early customer engagement could help retention.

### 4. Churn by Payment Method

| Payment Method            | Churn Rate |
| ------------------------- | ---------: |
| Electronic Check          |        45% |
| Mailed Check              |        19% |
| Bank Transfer (Automatic) |        17% |
| Credit Card (Automatic)   |        15% |

💡 **Insight:** Electronic check customers have the highest observed churn rate.

---

## 💻 SQL Skills Demonstrated

Completed 17 business-oriented SQL analyses using:

| SQL Concept         | Application                    |
| ------------------- | ------------------------------ |
| SELECT & WHERE      | Customer filtering             |
| GROUP BY            | Customer segmentation          |
| Aggregate Functions | Revenue and churn calculations |
| CASE WHEN           | Conditional classification     |
| Subqueries          | Average charge comparisons     |
| CTE                 | Multi-step analysis            |
| RANK()              | Customer ranking               |
| ROW_NUMBER()        | Top customer identification    |
| LAG() & LEAD()      | Previous and next row analysis |
| PARTITION BY        | Contract-wise analysis         |
| Window Functions    | Advanced customer analytics    |

### ⭐ Featured Business Analysis

**Finding the Top 3 Highest-Paying Customers Within Each Contract**

```sql
WITH ranked_customers AS (
    SELECT
        customerID,
        Contract,
        MonthlyCharges,
        ROW_NUMBER() OVER (
            PARTITION BY Contract
            ORDER BY MonthlyCharges DESC
        ) AS customer_rank
    FROM customers
)
SELECT *
FROM ranked_customers
WHERE customer_rank <= 3;
```

This query identifies the top three customers by monthly charges within each contract category.

---

## 💡 Business Recommendations

Based on the analysis:

- 🎯 Focus on retaining customers during their first year.
- 📑 Investigate why month-to-month customers have higher churn.
- 💳 Explore the reasons behind higher churn among electronic check users.
- 💰 Review pricing and service satisfaction among high-charge customers.
- 🤝 Improve customer onboarding and support.

*Note: These are recommendations based on observed patterns, not proof of causation.*

---

## 📂 Repository Structure

```text
Customer-Churn-Retention-Analytics/
│
├── 📁 Dataset/
│   └── Cleaned_Customer_Churn.csv
│
├── 📁 Python/
│   └── Customer_Churn_Analysis.ipynb
│
├── 📁 SQL/
│   └── Customer_Churn_Analysis.sql
│
├── 📁 Documentation/
│   └── Customer_Churn_SQL_17_Business_Questions.docx
│
└── 📄 README.md
```

---

## 🏁 Project Conclusion

This project demonstrates how Python and MySQL can work together to transform raw customer data into meaningful business insights.

By analysing customer behaviour, spending patterns, contract types, payment methods, and tenure, I developed a better understanding of customer churn and retention.

**The biggest takeaway: Retaining existing customers starts with understanding why they leave.**

---

## 👨‍💻 About This Project

**Project:** Customer Churn & Retention Analytics Using Python and MySQL

**Focus Areas:** Data Cleaning | Exploratory Data Analysis | SQL | Customer Analytics | Business Insights

**Tools:** Python | Pandas | NumPy | Matplotlib | Seaborn | MySQL

⭐ If you find this project interesting, feel free to explore the repository!
