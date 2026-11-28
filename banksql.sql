select * from bank_table

-- Total application
select COUNT (id) as total_application from bank_table 
-- 38576

-- Total Loan Application MTD
Select COUNT(id) as totalLoanApplication from bank_table
where MONTH(issue_date) =12
-- 4314

-- Total Loan Application PMTD
Select COUNT(id) as totalLoanApplication from bank_table
where MONTH(issue_date) =11
-- 4035

-- Total funded  amount
Select sum(loan_amount) as	MTDFundedAmount from bank_table
--435757075

-- Total funded  amount MTD
Select sum(loan_amount) as	MTDFundedAmount from bank_table
where MONTH(issue_date) =12
-- 53981425

-- Total funded  amount PMTD
Select sum(loan_amount) as PMTDFundedAmount from bank_table
where MONTH(issue_date) =11
-- 47754825

--Total Payment Recevied
select SUM(total_payment) as totalAmountRecevied from bank_table
--473070933

-- Total Payment MTD
select SUM(total_payment) as MTDAmountRecevied from bank_table
where MONTH(issue_date) =12
--58074380

-- Total Payment PMTD
select SUM(total_payment) as PMTDAmountRecevied from bank_table
where MONTH(issue_date) =11
--50132030

-- Average interest rate
select AVG(int_rate)*100 as avg_int_rate from Bank_Table
-- 12.0488314172048

-- MTD average interest rate
select AVG(int_rate)*100 as MTD_avg_int_rate from Bank_Table
where MONTH(issue_date) =12
--12.3560408676042

-- PMTD average interest rate
select AVG(int_rate)*100 as PMTD_avg_int_rate from Bank_Table
where MONTH(issue_date) =11
--11.9417175498261

-- Average DTI
select AVG(dti)*100 as Avg_DTI from Bank_Table
--13.3274331211432

-- MTD average DTI
select AVG(dti)*100 as MTD_avg_dti from Bank_Table
where MONTH(issue_date) =12
--13.6655377880425

-- PMTD average DTI
select AVG(dti)*100 as PMTD_avg_dti from Bank_Table
where MONTH(issue_date) =11
--13.3027335836364

--Good Loan Percentage
select(COUNT(case when loan_status ='Fully Paid' or loan_status ='Current' then id end)* 100.0)/
COUNT(id) as good_loan_percentage from Bank_Table
--86.175342181667

--Good Loan Application
select COUNT(id) as good_loan_application  from	Bank_Table where loan_status ='Fully Paid' or loan_status ='Current'
--33243

--GOOD loan funded amount
select SUM(loan_amount) as good_loan_funded from Bank_Table where loan_status ='Fully Paid' or loan_status ='Current'
--370224850

-- Good Loan Amount Recevied
select SUM(total_payment) as good_loan_funded from Bank_Table where loan_status ='Fully Paid' or loan_status ='Current'
--435786170


-- Bad loan percentage
select
count(case when loan_status = 'charged off' then id END)* 100.0/ COUNT(id) as Bad_Loan_Percentage
from Bank_Table
--13.824657818332

--Bad Loan Application
Select COUNT(id) as bad_loan_application from Bank_Table where loan_status = 'charged off'
--5333

--Bank LOAN funded amount
select SUM(loan_amount) as bad_loan_funded_amount from Bank_Table
where  loan_status = 'charged off' 
--65532225

--Bad Loan Amount Recieved
select sum(total_payment) as Bas_Loan_Amount from Bank_Table
where  loan_status = 'charged off'
--37284763

-- Loan  status
select 
loan_status,
count(id) as loancount,
sum(total_payment) as total_amount_recevied,
sum(loan_amount) as total_funded_amount,
avg(int_rate*100) as interest_rate,
avg(dti * 100) as DTI
FROM bank_table
group by 
loan_status

-- MTD LOAN status
select 
loan_status,
sum(total_payment) as MTD_amount_recevied,
sum(loan_amount) as MTD_funded_amount
FROM bank_table
WHERE MONTH(issue_date) =12
group by 
loan_status

--bank loan report
select
MONTH(issue_date) as month_number,
DATENAME(month,issue_date) as month_name,
COUNT(id) as  total_loan_application,
SUM(loan_amount) as  total_funded_amount,
sum(total_payment) as total_amount_recevied
from bank_table
group by month(issue_date),DATENAME(month,issue_date)
order by month(issue_date)

--state wise
select
address_state as state,
count(id) as total_application,
SUM(loan_amount) as  total_funded_amount,
sum(total_payment) as total_amount_recevied
from bank_table
group by address_state
order by address_state

--term
select
term as	Term,
count(id) as total_application,
SUM(loan_amount) as  total_funded_amount,
sum(total_payment) as total_amount_recevied
from bank_table
group by term
order by term

--employee length
select
emp_length as	employee_length,
count(id) as total_application,
SUM(loan_amount) as  total_funded_amount,
sum(total_payment) as total_amount_recevied
from bank_table
group by emp_length
order by emp_length

--pupose
select 
purpose as	PURPOSE,
count(id) as total_application,
SUM(loan_amount) as  total_funded_amount,
sum(total_payment) as total_amount_recevied
from bank_table
group by purpose
order by purpose

--home owenership
select 
home_ownership as home_owenership,
count(id) as total_application,
SUM(loan_amount) as  total_funded_amount,
sum(total_payment) as total_amount_recevied
from bank_table
group by home_ownership
order by home_ownership

