use hospital;
select * from hospital.table;

DESC hospital.table;

ALTER TABLE hospital.`table`
ADD COLUMN Admission_Date_New DATE,
ADD COLUMN Discharge_Date_New DATE;

SET SQL_SAFE_UPDATES = 0;

UPDATE hospital.`table`
SET
    Admission_Date_New = STR_TO_DATE(Admission_Date, '%d-%m-%Y'),
    Discharge_Date_New = STR_TO_DATE(Discharge_Date, '%d-%m-%Y');
    
    SELECT
    Admission_Date,
    Admission_Date_New,
    Discharge_Date,
    Discharge_Date_New
FROM hospital.`table`
LIMIT 10;

ALTER TABLE hospital.`table`
DROP COLUMN Admission_Date,
DROP COLUMN Discharge_Date;

ALTER TABLE hospital.`table`
RENAME COLUMN Admission_Date_New TO Admission_Date,
RENAME COLUMN Discharge_Date_New TO Discharge_Date;

DESC hospital.`table`;

#1 Find the youngest and oldest patient
select min(age) as youngest,max(age) as oldest from hospital.table;

#2 Count patients by gender.
select gender,count(patient_id) from hospital.table
group by gender;

#3 Find the average age by department.
select department,round(avg(age),0) from hospital.table
group by department;

#4 Find the department with the highest number of patients.
select department,count(patient_id) from hospital.table
group by department
order by count(patient_id) desc
limit 1;

#5 Top 5 cities by revenue.
select city,round(sum(billing_amount),1) as revenue from hospital.table
group by city
order by revenue desc
limit 5;

#6 Categorize patients into age groups.
select case
when age<=18 then "0-18"
when age between 19 and 35 then "19-35"
when age between 36 and 60 then "36-60"
else "60+"
end as age_group,
count(patient_id) from hospital.table
group by age_group;

#7 Rank doctors by revenue
select doctor,round(sum(billing_amount),2) as revenue ,
rank() over(order by sum(billing_amount) desc) as doctors_rank  
from hospital.table
group by doctor; 

#8 Departments with average billing above ₹40,000.
select department,avg(billing_amount) from hospital.table
group by department
having avg(billing_amount) > 30000;

#9.Percentage of insured patients.
select round(count(case when insurance="yes" then 1 end)*100/count(*),2) as "insured percentage"
from hospital.table;

#10 
SELECT
Department,
COUNT(*) AS Total_Patients,
ROUND(AVG(Age),2) AS Avg_Age,
ROUND(AVG(Wait_Time_Min),2) AS Avg_Wait,
ROUND(AVG(Billing_Amount),2) AS Avg_Billing,
SUM(Billing_Amount) AS Total_Revenue,
ROUND(AVG(DATEDIFF(Discharge_Date, Admission_Date)),2) AS Avg_Stay
FROM hospital.`table`
GROUP BY Department
ORDER BY Total_Revenue DESC;




