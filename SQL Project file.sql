create database employee_db;

use employee_db;

-- Table 1: Job Department 
CREATE TABLE JobDepartment ( 
    Job_ID INT PRIMARY KEY, 
    jobdept VARCHAR(50), 
    name VARCHAR(100), 
    description TEXT, 
    salaryrange VARCHAR(50) 
);

select * from JobDepartment;

 -- Table 2: Salary/Bonus 
CREATE TABLE SalaryBonus ( 
    salary_ID INT PRIMARY KEY, 
    Job_ID INT, 
    amount DECIMAL(10,2), 
    annual DECIMAL(10,2), 
    bonus DECIMAL(10,2), 
    CONSTRAINT fk_salary_job FOREIGN KEY (job_ID) REFERENCES JobDepartment(Job_ID) 
        ON DELETE CASCADE ON UPDATE CASCADE 
); 

select * from SalaryBonus;

-- Table 3: Employee 
CREATE TABLE Employee ( 
    emp_ID INT PRIMARY KEY, 
    firstname VARCHAR(50), 
    lastname VARCHAR(50), 
    gender VARCHAR(10), 
    age INT, 
    contact_add VARCHAR(100), 
    emp_email VARCHAR(100) UNIQUE, 
    emp_pass VARCHAR(50), 
    Job_ID INT, 
    CONSTRAINT fk_employee_job FOREIGN KEY (Job_ID) 
        REFERENCES JobDepartment(Job_ID) 
        ON DELETE SET NULL 
        ON UPDATE CASCADE 
); 

select * from Employee;

 -- Table 4: Qualification 
CREATE TABLE Qualification ( 
    QualID INT PRIMARY KEY, 
    Emp_ID INT, 
    Position VARCHAR(50), 
    Requirements VARCHAR(255), 
    Date_In DATE, 
    CONSTRAINT fk_qualification_emp FOREIGN KEY (Emp_ID) 
        REFERENCES Employee(emp_ID) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE 
); 

select * from Qualification;

 -- Table 5: Leaves 
CREATE TABLE Leaves ( 
    leave_ID INT PRIMARY KEY, 
    emp_ID INT, 
    date DATE, 
    reason TEXT, 
    CONSTRAINT fk_leave_emp FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID) 
        ON DELETE CASCADE ON UPDATE CASCADE 
); 

select * from Leaves;

 -- Table 6: Payroll 
CREATE TABLE Payroll ( 
    payroll_ID INT PRIMARY KEY, 
    emp_ID INT, 
    job_ID INT, 
    salary_ID INT, 
    leave_ID INT, 
    date DATE, 
    report TEXT, 
    total_amount DECIMAL(10,2), 
    CONSTRAINT fk_payroll_emp FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID) 
        ON DELETE CASCADE ON UPDATE CASCADE, 
    CONSTRAINT fk_payroll_job FOREIGN KEY (job_ID) REFERENCES JobDepartment(job_ID) 
        ON DELETE CASCADE ON UPDATE CASCADE, 
    CONSTRAINT fk_payroll_salary FOREIGN KEY (salary_ID) REFERENCES 
SalaryBonus(salary_ID) 
        ON DELETE CASCADE ON UPDATE CASCADE, 
    CONSTRAINT fk_payroll_leave FOREIGN KEY (leave_ID) REFERENCES Leaves(leave_ID) 
        ON DELETE SET NULL ON UPDATE CASCADE 
); 

select * from Payroll;

--- Analysis Questions 

--- 1. EMPLOYEE INSIGHTS 

--- ● How many unique employees are currently in the system? 
select count(distinct emp_id) as "No_of_Employees"
 from Employee;

--- ● Which departments have the highest number of employees? 
select jd.jobdept,count(e.emp_id) as "No_of_Employees" 
from jobdepartment as jd
join Employee as e
on jd.job_id = e.job_id
group by jd.jobdept
order by No_of_Employees desc;

--- ● What is the average salary per department? 
select jd.jobdept,avg(s.amount) as "Average_salary"
from jobdepartment as jd
join salarybonus as s
on jd.job_id = s.job_id
group by jd.jobdept;


--- ● Who are the top 5 highest-paid employees? 
select e.emp_ID,CONCAT(e.firstname, ' ', e.lastname) AS employee_name,
jd.jobdept AS department,s.amount AS salary
FROM Employee e
JOIN JobDepartment jd
ON e.Job_ID = jd.Job_ID
JOIN SalaryBonus s
ON jd.Job_ID = s.Job_ID
ORDER BY s.amount DESC
LIMIT 5;

--- ● What is the total salary expenditure across the company? 
select sum(amount) as "Total_salary_expenditure"
from salarybonus as s
join employee as e
on s.job_id = e.job_id;

--- 2. JOB ROLE AND DEPARTMENT ANALYSIS 

--- ● How many different job roles exist in each department? 
select jobdept,count(distinct name) as "No_of_roles" 
from jobdepartment
group by jobdept;

--- ● What is the average salary range per department? 
select jobdept,GROUP_CONCAT(DISTINCT salaryrange) AS salary_ranges
from jobdepartment
group by jobdept;

--- ● Which job roles offer the highest salary? 
select jd.name,jd.jobdept,s.amount
from jobdepartment as jd
join salarybonus as s
on jd.job_id = s.job_id
order by s.amount desc;

--- ● Which departments have the highest total salary allocation? 
select jd.jobdept,sum(s.amount) as "Total_salary_allocation"
from jobdepartment as jd
join salarybonus as s
on jd.job_id = s.job_id
group by jobdept
order by Total_salary_allocation desc; 

--- 3. QUALIFICATION AND SKILLS ANALYSIS 

--- ● How many employees have at least one qualification listed?
 select count(distinct Emp_ID) as "Atleast_one_qualification"
 from qualification;
 
--- ● Which positions require the most qualifications? 
select position,count(QualID) as "total_qualifications"
from qualification
group by position
order by total_qualifications desc;

--- ● Which employees have the highest number of qualifications? 
SELECT 
    e.emp_ID,
    CONCAT(e.firstname, ' ', e.lastname) AS employee_name,
    COUNT(q.QualID) AS qualification_count
FROM Employee e
JOIN Qualification q
    ON e.emp_ID = q.Emp_ID
GROUP BY e.emp_ID, employee_name
ORDER BY qualification_count DESC;

--- ● List employees along with their qualifications and skills
select e.emp_ID,CONCAT(e.firstname, ' ', e.lastname) AS employee_name,
q.Position,q.Requirements,q.Date_In
from Employee as e
join Qualification as q
on e.emp_ID = q.Emp_ID
order by q.Date_In desc;

--- 4. LEAVE AND ABSENCE PATTERNS 

--- ● Which year had the most employees taking leaves? 
select Year(date),count(distinct emp_id) as "No_of_Employees_Taking_leaves"
from leaves
group by Year(date);

--- ● What is the average number of leave days taken by its employees per department? 
select jd.jobdept,avg(distinct l.leave_id) as "Avg_no_of_leaves"
from jobdepartment as jd
join employee as e
on jd.job_id = e.job_id
join leaves as l
on e.emp_id = l.emp_id
group by jd.jobdept;

 
--- ● What is the total number of leave days taken company-wide?
 select count(leave_id) as "Total_leaves"
 from leaves;
 
--- ● How do leave days correlate with payroll amounts? 
select e.emp_ID,CONCAT(e.firstname, ' ', e.lastname) AS employee_name,
COUNT(l.leave_ID) AS total_leaves,SUM(p.total_amount) AS total_payroll
FROM Employee as e
LEFT JOIN Leaves as l
ON e.emp_ID = l.emp_ID
LEFT JOIN Payroll as p
ON e.emp_ID = p.emp_ID
GROUP BY e.emp_ID, employee_name;

--- 5. PAYROLL AND COMPENSATION ANALYSIS 

--- ● What is the total monthly payroll processed? 
select sum(total_amount) as "Total_monthly_payroll"
from payroll;

--- ● What is the average bonus given per department? 
select jd.jobdept,avg(s.bonus) as "Avg_bonus"
from jobdepartment as jd
join salarybonus as s
on jd.job_id = s.job_id
group by jd.jobdept;

--- ● Which department receives the highest total bonuses? 
select jd.jobdept,sum(s.bonus) as"total_bonus"
from jobdepartment as jd
join salarybonus as s
on jd.job_id = s.job_id
group by jd.jobdept
order by total_bonus desc;

--- ● What is the average value of total_amount after considering leave deductions? 
select avg(total_amount) as "avg_total_amount"
from payroll;
