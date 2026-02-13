# SQL-Employee-Management-System-Project

###  Project Overview

The Employee Management System (EMS) is a relational database project built using SQL to efficiently manage employee data, departments, payroll, qualifications, and leave records.

This project demonstrates strong knowledge of:

Relational Database Design

Primary & Foreign Key Constraints

SQL Joins

Aggregations & Analytical Queries

Business Insight Generation

### Business Problem

Many organizations struggle with:

Data duplication across systems

Payroll miscalculations

Inefficient leave tracking

Lack of transparency in salary & bonus distribution

Difficulty generating workforce reports

Without a centralized SQL database, HR decision-making becomes slow and error-prone.

### Project Objective

Design a structured relational database

Ensure data integrity using Primary & Foreign Keys

Implement cascading rules for consistency

Generate business insights using SQL queries

Support HR decision-making with analytical reports

### Database Design
The following  Tables were Created

Job_Department:Stores job roles, departments, and salary ranges

Salary_Bonus:Contains salary, bonus, and annual pay details

Employee:Stores employee personal & contact information

Qualification:Records employee qualifications and skills

Leaves:Tracks leave records with dates and reasons

Payroll:Calculates employee net payments

### Entity Relationships
Job Department → Employee	One-to-Many (1:M)
Job Department → Salary Bonus	One-to-One (1:1)
Employee → Qualification	One-to-Many (1:M)
Employee → Leaves	One-to-Many (1:M)
Employee → Payroll	One-to-Many (1:M)
Leaves → Payroll	One-to-One (1:1)

### Key SQL Analysis Performed

Departments with highest number of employees

Top 5 highest-paid employees

Job roles count per department

Total salary allocation per department

Average salary per department

Year with highest leave records

Average bonus per department

Department receiving highest bonuses

Employees with qualifications & skills

### Key Business Insights

IT and Finance departments have the highest workforce and salary allocation.

Technical roles (IT Director, IT Manager) receive the highest compensation.

Payroll expenses show steady growth.

Some employees lack certifications → training opportunity.

Bonus distribution is heavily concentrated in technical departments.

### Challenges Faced

Designing correct table relationships

Implementing foreign keys with cascading rules

Writing complex multi-table joins

Maintaining consistent date formats (YYYY-MM-DD)

Preventing duplicate entries using unique constraints

### Recommendations

Provide skill development and certification programs

Monitor leave trends for workforce planning

Optimize salary and bonus distribution based on performance

Maintain centralized structured HR database for transparency

### Conclusion

This project successfully demonstrates:

✔ Strong SQL fundamentals
✔ Relational database design expertise
✔ Analytical query writing skills
✔ Real-world HR data analysis capability

The Employee Management System enhances operational transparency and supports data-driven HR decisions.

### Presented By

Mekala Chandra Kiran
🎓 B.Tech – Computer Science & Engineering
🏫 Innomatics Research Labs, Hyderabad

🔗 LinkedIn: https://www.linkedin.com/in/mekala-chandra-kiran-6a2136389/

💻 GitHub: https://github.com/mekalachandrakiran123
