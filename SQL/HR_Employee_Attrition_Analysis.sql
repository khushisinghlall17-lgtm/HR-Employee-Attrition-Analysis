	CREATE TABLE hr_attrition (
    age INT,
    attrition VARCHAR(3),
    business_travel VARCHAR(50),
    daily_rate INT,
    department VARCHAR(100),
    distance_from_home INT,
    education INT,
    education_field VARCHAR(100),
    employee_count INT,
    employee_number INT,
    environment_satisfaction INT,
    gender VARCHAR(20),
    hourly_rate INT,
    job_involvement INT,
    job_level INT,
    job_role VARCHAR(100),
    job_satisfaction INT,
    marital_status VARCHAR(30),
    monthly_income INT,
    monthly_rate INT,
    num_companies_worked INT,
    over18 VARCHAR(5),
    over_time VARCHAR(5),
    percent_salary_hike INT,
    performance_rating INT,
    relationship_satisfaction INT,
    standard_hours INT,
    stock_option_level INT,
    total_working_years INT,
    training_times_last_year INT,
    work_life_balance INT,
    years_at_company INT,
    years_in_current_role INT,
    years_since_last_promotion INT,
    years_with_curr_manager INT
);

select * from hr_attrition;

select count(*)
from hr_attrition;

select *
from hr_attrition
limit 10;

select age, department, job_role, monthly_income
from hr_attrition
where attrition='Yes';

select count(employee_number)as total_employees,
count(distinct department)as unique_departments
from hr_attrition;

select department, count(*) as employees_left
from hr_attrition
where attrition = 'Yes'
group  by department
order  by employees_left DESC;


SELECT job_role, count(*) AS employees_left
from hr_attrition
where attrition = 'Yes'
group by job_role
order by employees_left DESC;

select
over_time, 
sum(case when  attrition = 'Yes' then 1 Else 0 END) AS employees_left,
sum(case when  attrition ='No' then 1 ELSE 0 END) AS Employees_stayed
from hr_attrition
group by over_time;

select
round(100.0*sum(case when attrition = 'Yes' then 1 ELSE 0 END)/COUNT(*),2) as attriton_rate_pct
from hr_attrition;

select attrition, round(avg(monthly_income),2)as average_income
from hr_attrition
group by attrition;

select department, count(*) as employees_left
from hr_attrition
where attrition = 'Yes'
group by department
order by  employees_left desc
limit 3;




