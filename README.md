# Loan Default Risk & Approval Analytics

## Project Overview
This project analyzes loan application data to identify 
key factors affecting loan approval decisions. 
The analysis combines Python, SQL, and Power BI to deliver 
end-to-end insights for banking and financial institutions.

## Business Problem
Banks face significant risk when approving loans to potential 
defaulters. This project identifies which factors most 
significantly impact loan approval decisions and flags 
high-risk approved loans for review.

## Tools & Technologies
- Python (Pandas, NumPy, Matplotlib, Seaborn, Scipy)
- MySQL (12 Business Queries)
- Power BI (4 Page Interactive Dashboard)
- Jupyter Notebook

## Dataset
- Source: Kaggle — Loan Prediction Dataset
- Rows: 614 applications
- Columns: 13 features
- Target Variable: Loan_Status (Y/N)

## Project Structure
 loan-default-risk-project/
│
├── loan_analysis.ipynb   # Python EDA + Stats
├── loan_analysis.sql     # SQL Business Queries
├── loan_clean.csv        # Cleaned Dataset
├── Loan_Default_Risk_Analysis.pbix  # Power BI Dashboard
└── README.md             # Project Description
## Analysis Workflow
1. Data Cleaning & Preprocessing (Python)
2. Exploratory Data Analysis (Python)
3. Statistical Hypothesis Testing (Python)
4. Business Query Analysis (SQL)
5. Interactive Dashboard (Power BI)

## Key Findings
- Overall loan approval rate is 68.73%
- Credit history is the strongest approval factor
  - Good credit = 79.05% approval rate
  - Bad credit = only 7.87% approval rate
  - 10x difference between good and bad credit
- Semiurban areas have highest approval rate (76.82%)
- Graduates have 9.64% higher approval than non-graduates
- Married applicants have 8.91% higher approval rate
- Income alone does NOT determine loan approval
- 4 high risk approved loans identified for review
- Gender and employment type have no significant effect

## Statistical Analysis
Chi-Square Tests performed on all categorical variables:

| Factor | P-Value | Result |
|---|---|---|
| Credit History | 0.0000 | Significant |
| Married | 0.0296 | Significant |
| Education | 0.0431 | Significant |
| Property Area | 0.0021 | Significant |
| Gender | 0.7391 | Not Significant |
| Self Employed | 1.0000 | Not Significant |

## Power BI Dashboard
4 page interactive dashboard containing:
- Page 1: Overview (KPI Cards + Donut Chart)
- Page 2: Demographic Analysis
- Page 3: Financial Analysis
- Page 4: Filters & Slicers

## Business Recommendations
1. Prioritize credit history screening in approval process
2. Design special loan products for rural applicants
3. Review 4 identified high risk approved loans immediately
4. Gender neutral lending policy is already in practice
5. Focus marketing efforts on semiurban areas

## Author
Thakur Sai Kiran Singh
- LinkedIn: linkedin.com/in/sai-kiran-singh-thakur-757093285
- GitHub: github.com/Thakursaikiransingh
