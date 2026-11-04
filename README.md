# Bank Customer Churn Analysis

## Project Overview

This project analyzes customer churn in a bank to identify customer segments and account-related factors associated with customer attrition.

The project follows an end-to-end data analytics workflow, starting with data cleaning and exploratory data analysis in Python, followed by SQL-based analysis and an interactive Power BI dashboard.

## Dashboard Preview

![Bank Customer Churn Dashboard](images/dashboard.png)

The interactive Power BI dashboard provides insights into customer churn,
retention, geography, age groups, membership status, and product usage.

## Business Objectives

- Calculate the overall customer churn and retention rates.
- Identify geographical regions with higher customer churn.
- Analyze churn patterns across age groups and gender.
- Understand the relationship between product usage, account balance, and customer churn.
- Examine how customer activity, credit score, and tenure relate to churn.
- Present insights through an interactive Power BI dashboard.

## Tools and Technologies

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **SQL:** Microsoft SQL Server
- **Business Intelligence:** Power BI
- **Environment:** Jupyter Notebook

## Project Workflow

1. **Data Cleaning and Preparation (Python)**
   - Inspected customer and account information from Excel sheets.
   - Identified and removed duplicate records.
   - Handled missing values and invalid salary entries.
   - Standardized country names.
   - Converted currency columns into numeric data types.
   - Standardized Yes/No values into binary values.
   - Merged customer and account datasets using CustomerId.
   - Validated credit card ownership against a reference CSV dataset.
   - Exported the cleaned dataset.

2. **Exploratory Data Analysis (Python)**
   - Analyzed overall customer churn distribution.
   - Examined churn by geography, gender, and age group.
   - Investigated churn across product count, credit score, tenure, and account balance.
   - Visualized customer churn patterns using charts.

3. **SQL Analysis (Microsoft SQL Server)**
   - Calculated overall churn and retention rates.
   - Analyzed churn across customer demographics and account characteristics.
   - Used GROUP BY, CASE, aggregate functions, and conditional calculations.
   - Performed customer segmentation and cross-dimensional analysis.

4. **Power BI Dashboard**
   - Developed an interactive dashboard.
   - Created KPI cards for churn, retention, and total customers.
   - Added visualizations for geography, membership, tenure, age groups, and product distribution.
   - Built a gender and credit score comparison matrix.
   - Added slicers for interactive exploration.

## Key Findings

- The dataset contains **10,000 customers**, with **2,037 churned customers**.
- The overall customer churn rate is **20.37%**.
- Germany has the highest geographical churn rate at **32.44%**.
- Customers aged 46–55 have the highest churn rate at **50.57%** among the analyzed age groups.
- Inactive members have a higher churn rate (**26.85%**) than active members (**14.27%**).
- Customers with four bank products have a 100% churn rate, although this group contains only 60 customers.
- Female customers have a higher churn rate (**25.07%**) than male customers (**16.46%**).

These findings describe associations in the dataset and do not establish causation.

## Repository Structure

```text
bank-customer-churn-analysis/
├── data/
│   ├── raw/
│   └── processed/
├── notebooks/
│   └── 01_Bank_Churn_Data_Cleaning_EDA.ipynb
├── sql/
│   └── 01_Bank_Churn_Analysis.sql
├── dashboard/
│   └── Bank_Churn_Dashboard.pbix
├── images/
│   └── Bank_Churn_Dashboard.png
├── README.md
├── requirements.txt
└── .gitignore
```

## How to Run the Project

1. Clone this repository.
2. Install the required Python libraries using:

   `pip install -r requirements.txt`

3. Open the Jupyter notebook in the `notebooks` folder.
4. Execute the notebook cells to perform data cleaning and EDA.
5. Import the cleaned CSV into Microsoft SQL Server.
6. Execute the SQL script in SQL Server Management Studio.
7. Open the Power BI dashboard file to explore the results.

**Note:** Update file paths and SQL Server connection details according to your local environment.

## Conclusion

This project demonstrates an end-to-end data analytics workflow involving data cleaning, exploratory analysis, SQL querying, and interactive dashboard development. It highlights customer segments with different churn rates and provides insights that can help guide further customer-retention analysis.
