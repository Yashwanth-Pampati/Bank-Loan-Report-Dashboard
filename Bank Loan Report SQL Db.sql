use Bank_Loan_db

Select * From bank_loan_data

-- Total Loan Applications
Select count(id) as Total_Loan_Applications from bank_loan_data 

-- MTD
Select count(id) as MTD_Total_Loan_Applications from bank_loan_data 
WHERE Month(issue_date)= 12 AND YEAR(issue_date) = 2021

--PMTD
Select count(id) as PMTD_Total_Loan_Applications from bank_loan_data 
WHERE Month(issue_date)= 11 AND YEAR(issue_date) = 2021

-- TOTAL FUNDED AMOUNT
Select Sum(loan_amount) as Total_Funded_Amount From bank_loan_data

-- TOTAL FUNDED AMOUNT MTD
Select Sum(loan_amount) as MTD_Total_Funded_Amount From bank_loan_data
WHERE Month(issue_date)=12 AND YEAR(issue_date) = 2021

-- TOTAL FUNDED AMOUNT PMTD
Select Sum(loan_amount) as PMTD_Total_Funded_Amount From bank_loan_data
WHERE Month(issue_date)=11 AND YEAR(issue_date) = 2021

-- TOTAL AMOUNT RECEIVED
SELECT SUM(Total_Payment) as TOTAL_AMOUNT_RECEIVED From bank_loan_data

-- TOTAL AMOUNT RECEIVED MTD
SELECT SUM(Total_Payment) as MTD_TOTAL_AMOUNT_RECEIVED From bank_loan_data
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021 

-- TOTAL AMOUNT RECEIVED PMTD
SELECT SUM(Total_Payment) as PMTD_TOTAL_AMOUNT_RECEIVED From bank_loan_data
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2021 


-- AVERAGE INTEREST RATE
SELECT ROUND(AVG(int_rate) , 4) * 100 AS AVG_INT_RATE FROM bank_loan_data

-- AVERAGE INTEREST RATE MTD
SELECT ROUND(AVG(int_rate), 4) *100  AS MTD_AVG_INT_RATE FROM bank_loan_data
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021

-- AVERAGE INTEREST RATE PMTD
SELECT ROUND(AVG(int_rate), 4) *100  AS PMTD_AVG_INT_RATE FROM bank_loan_data
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2021

-- AVG DTI
SELECT ROUND(AVG(dti),4) * 100 AS AVG_DTI from bank_loan_data

-- AVG MTD DTI
SELECT ROUND(AVG(dti),4) * 100 AS MTD_AVG_DTI from bank_loan_data
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021

-- AVG PMTD DTI
SELECT ROUND(AVG(dti),4) * 100 AS PMTD_AVG_DTI from bank_loan_data
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2021

SELECT loan_status FROM bank_loan_data

--- GOOD LOAN ISSUED

-- Good Loan Percentage
SELECT (COUNT(CASE WHEN loan_status = 'Fully Paid' OR loan_status = 'Current' THEN id END)*100)/
	COUNT(id) AS GOOD_LOAN_PERCENTAGE FROM bank_loan_data

-- Good Loan Applications
SELECT COUNT(id) AS GOOD_LOAN_APPLICATIONS FROM bank_loan_data
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

-- Good Loan Funded Amount
SELECT SUM(loan_amount) AS GOOD_LOAN_FUNDED_AMOUNT FROM bank_loan_data
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

-- Good Loan Amount Received
SELECT SUM(total_payment) AS Good_Loan_amount_received FROM bank_loan_data
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

--- BAD LOAN ISSUED
-- Bad Loan Percentage
SELECT (COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100.0) / 
COUNT(id) AS BAD_LOAN_PERCENTAGE FROM bank_loan_data

-- Bad Loan Applications
SELECT COUNT(id) AS Bad_Loan_Applications FROM bank_loan_data
WHERE loan_status = 'Charged Off'

-- Bad Loan Funded Amount
SELECT SUM(loan_amount) AS Bad_Loan_Funded_amount FROM bank_loan_data
WHERE loan_status = 'Charged Off'

-- Bad Loan Amount Received
SELECT SUM(total_payment) AS Bad_Loan_amount_received FROM bank_loan_data
WHERE loan_status = 'Charged Off'

-- LOAN STATUS
SELECT
        loan_status,
        COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
        SUM(total_payment) AS TOTAL_AMOUNT_RECEIVED,
        SUM(loan_amount) AS TOTAL_FUNDED_AMOUNT,
        AVG(int_rate * 100) AS INTEREST_RATE,
        AVG(dti * 100) AS DTI
    FROM
        bank_loan_data
    GROUP BY
        loan_status

SELECT 
	loan_status, 
	SUM(total_payment) AS MTD_TOTAL_AMOUNT_RECEIVED, 
	SUM(loan_amount) AS MTD_TOTAL_FUNDED_AMOUNT 
FROM bank_loan_data
WHERE MONTH(issue_date) = 12 
GROUP BY loan_status

-- BANK LOAN REPORT / OVERVIEW

-- MONTH
SELECT 
	MONTH(issue_date) AS MONTH_NUMBER, 
	DATENAME(MONTH, issue_date) AS MONTH_NAME, 
	COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
	SUM(loan_amount) AS TOTAL_FUNDED_AMOUNT,
	SUM(total_payment) AS TOTAL_AMOUNT_RECEIVED
FROM bank_loan_data
GROUP BY MONTH(issue_date), DATENAME(MONTH, issue_date)
ORDER BY MONTH(issue_date)

-- STATE
SELECT 
	address_state AS STATE, 
	COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
	SUM(loan_amount) AS TOTAL_FUNDED_AMOUNT,
	SUM(total_payment) AS TOTAL_AMOUNT_RECEIVED
FROM bank_loan_data
GROUP BY address_state
ORDER BY address_state

-- TERM 
SELECT 
	term AS TERM,
	COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
	SUM(loan_amount) AS TOTAL_FUNDED_AMOUNT,
	SUM(total_payment) AS TOTAL_AMOUNT_RECEIVED
FROM bank_loan_data
GROUP BY term
ORDER BY term

-- EMPLOYEE LENGTH
SELECT
	emp_length AS EMPLOYEE_LENGTH,
	COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
	SUM(loan_amount) AS TOTAL_FUNDED_AMOUNT,
	SUM(total_payment) AS TOTAL_AMOUNT_RECEIVED
FROM bank_loan_data
GROUP BY emp_length 
ORDER BY emp_length 

-- PURPOSE
SELECT
	purpose AS PURPOSE,
	COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
	SUM(loan_amount) AS TOTAL_FUNDED_AMOUNT,
	SUM(total_payment) AS TOTAL_AMOUNT_RECEIVED
FROM bank_loan_data
GROUP BY purpose
ORDER BY purpose

-- HOME OWNERSHIP
SELECT 
	home_ownership AS HOME_OWNERSHIP, 
	COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS TOTAL_AMOUNT_RECEIVED
FROM bank_loan_data
GROUP BY home_ownership
ORDER BY COUNT(id) DESC
