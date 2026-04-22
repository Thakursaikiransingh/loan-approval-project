CREATE DATABASE loan_project;
USE loan_project;

CREATE TABLE loan_data (
    Loan_ID VARCHAR(20),
    Gender VARCHAR(10),
    Married VARCHAR(5),
    Dependents VARCHAR(5),
    Education VARCHAR(20),
    Self_Employed VARCHAR(5),
    ApplicantIncome INT,
    CoapplicantIncome FLOAT,
    LoanAmount FLOAT,
    Loan_Amount_Term FLOAT,
    Credit_History FLOAT,
    Property_Area VARCHAR(20),
    Loan_Status VARCHAR(5)
);

select* from loan_data;

select count(*)
from loan_data;

#Overall Approval Rate:
select
	count(*) as Total_Applications,
    sum(case when Loan_status='Y' Then 1 else 0 end) as Approved,
    sum(case when Loan_status='N' then 1 else 0 end) as Rejected,
    round(sum(case when Loan_Status='Y' then 1 else 0 end)*100.0/count(*),2) as Approval_Rate
from loan_Data;

# Approval Rate by Credit History:
select 
	credit_history,
	count(*) as Total,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    round(SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END)*100.0/count(*),2) as approval_rate
from loan_data
group by credit_history
order by approval_rate desc; 
    
 #Approval Rate by Property Area:
 select 
	property_area,
    count(*) as Total,
    sum(case when loan_status='Y' then 1 else 0 end) as approved,
    sum(case when loan_status='n' then 1 else 0 end) as rejected,
    round(sum(case when loan_status='y' then 1 else 0 end)*100.0/count(*),2) as approval_rate
from loan_data
group by property_area
order by approval_rate desc;

##approval rate by Education
SELECT 
	EDUCATION,
    COUNT(*) AS Total,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY Education
ORDER BY Approval_Rate DESC;

#approval by gender 
SELECT 
    Gender,
    COUNT(*) AS Total,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY Gender
ORDER BY Approval_Rate DESC;

# approval rate by married status
SELECT 
    Married,
    COUNT(*) AS Total,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY Married
ORDER BY Approval_Rate DESC;

#Average Income Approved vs Rejected:
select 
	loan_status,
    round(avg(ApplicantIncome),2) as AVG_APPLICANTINCOME,
    ROUND(AVG(CoapplicantIncome),2) AS AVG_COAPPLICANTINCOME,
    ROUND(avg(LOANAMOUNT),2) AS AVG_LOAN_AMOUNT
From loan_data
group by loan_status 
order by loan_status desc;

#Average Loan Amount by Property Area:
select 
	property_area,
    round(avg(LoanAmount),2) as avg_loan_amount,
    round(avg(ApplicantIncome),2) as avg_income,
    count(*) as total_applicants
from loan_data
group by Property_Area
ORDER BY Avg_Loan_Amount DESC;

#Top 10 Highest Income Applicants:
SELECT 
    Loan_ID,
    Gender,
    Education,
    ApplicantIncome,
    LoanAmount,
    Credit_History,
    Loan_Status
FROM loan_data
order by ApplicantIncome DESC
limit 10;

#Self Employed vs Salaried:
SELECT 
    Self_Employed,
    COUNT(*) AS Total,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY Self_Employed
ORDER BY Approval_Rate DESC;

#High Risk Applicants:
SELECT 
    Loan_ID,
    Gender,
    Education,
    ApplicantIncome,
    LoanAmount,
    Credit_History,
    Property_Area,
    Loan_Status
FROM loan_data
where credit_history=0 and loanamount>(select avg(loanamount) from loan_data) and loan_status='y'
order by loanamount desc;


#Approval Rate by Dependents:
SELECT 
    Dependents,
    COUNT(*) AS Total,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data
GROUP BY Dependents
ORDER BY Approval_Rate DESC;


-- Query 1: Overall Approval Rate
-- ================================================
SELECT 
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Approval_Rate
FROM loan_data;

/*
=================================================
OVERALL INSIGHTS AND FINDINGS
=================================================

Query 1: Overall Approval Rate
- Total applications = 614
- Approved = 422, Rejected = 192
- Overall approval rate = 68.73%
- Dataset is slightly imbalanced towards approvals

Query 2: Credit History vs Approval
- Good credit (1) = 79.05% approval rate
- Bad credit (0) = only 7.87% approval rate
- 10x difference between good and bad credit
- Credit history is strongest predictor of approval

Query 3: Property Area vs Approval
- Semiurban = 76.82% highest approval rate
- Urban = 65.84% second highest
- Rural = 61.45% lowest approval rate
- Location significantly impacts loan decisions

Query 4: Education vs Approval
- Graduate = 70.83% approval rate
- Not Graduate = 61.19% approval rate
- 9.64% higher approval for graduates
- Education is significant factor in approval

Query 5: Gender vs Approval
- Male = 69.12%, Female = 66.96%
- Only 2.16% difference
- Gender has no significant impact
- Fair lending practices confirmed

Query 6: Married vs Approval
- Married = 71.82% approval rate
- Not Married = 62.91% approval rate
- 8.91% higher approval for married applicants
- Banks consider married applicants more stable

Query 7: Average Income Approved vs Rejected
- Approved avg income = 5384
- Rejected avg income = 5446
- Rejected applicants have slightly higher income
- Income alone does NOT guarantee approval

Query 8: Average Loan Amount by Property Area
- Rural takes highest loans (151.45K avg)
- But Rural has lowest approval rate (61.45%)
- Banks consider rural properties higher risk

Query 9: Top 10 Highest Income Applicants
- All top earners are Male Graduates
- All have good credit history
- Even high earners get rejected
- Income alone is not enough for approval

Query 10: Self Employed vs Salaried
- Salaried = 68.80%, Self Employed = 68.29%
- Only 0.51% difference
- Employment type has no significant impact

Query 11: High Risk Approved Loans
- 4 high risk applicants identified
- Bad credit but approved for above average loans
- These represent potential default risks
- Risk team should review these cases

Query 12: Approval Rate by Dependents
- 2 dependents = highest approval (75.25%)
- 0 dependents = 68.61%
- 3+ dependents = lowest approval (64.71%)
- More dependents indicates higher financial burden

=================================================
KEY OVERALL FINDINGS
=================================================
1. Credit history is the strongest approval factor
2. Semiurban properties have highest approval rate
3. Income alone does not determine approval
4. Gender and employment type have no significant effect
5. 4 high risk approved loans need immediate review
*/