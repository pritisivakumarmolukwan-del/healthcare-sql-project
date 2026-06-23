create database healthcare_project;
use healthcare_project;

show tables;
select*from healthcare_dataset
limit 5;
-- How many total patients are in the dataset?
select count(*) from healthcare_dataset;

-- How many male and female patients are there?
select distinct gender from healthcare_dataset;
select gender,count(*) from healthcare_dataset
group by gender;

-- What is the average age of patients?
select avg(age) as avg_age from healthcare_dataset
;
-- Which blood type is most common among patients?
SHOW COLUMNS FROM healthcare_dataset;
select 'Blood Type' , count(*) from healthcare_dataset
group by 'Blood Type'
order by count(*) desc;

-- List all unique medical conditions.
select distinct `Medical Condition` from healthcare_dataset;

-- How many patients are admitted for each medical condition?
select `medical condition`,count(*) as total_pateints
 from healthcare_dataset
group by `medical condition`;

-- Which doctor has treated the highest number of patients?
select Doctor,count(*) as pateint_count from healthcare_dataset
group by Doctor
order by pateint_count desc
limit 1; 
-- How many patients are admitted in each hospital?
select Hospital,count(*) as pateint_count
from healthcare_dataset
group by Hospital
order by pateint_count;
-- Which insurance provider covers the most patients?
select `Insurance Provider`,count(*) as pateint_count
from healthcare_dataset
group by `Insurance Provider`
order by  pateint_count desc
limit 1;
-- What is the average billing amount for each admission type?
select `Admission Type`,avg(`Billing Amount`) as avg_billing
from healthcare_dataset
group by  `Admission Type`
order by avg_billing desc;

-- Which medical condition generates the highest total billing amount?
show columns from healthcare_dataset;
select `Medical Condition`,sum(`Billing Amount`) as total_billingamount
from healthcare_dataset
group by  `Medical Condition`
order by total_billingamount desc
limit 1;
-- What is the average billing amount for each medical condition?
select `Medical Condition`,avg(`Billing Amount`) as avg_billingamount
from healthcare_dataset
group by  `Medical Condition`
order by avg_billingamount desc
;
-- Which hospital has the highest average billing amount?
select `Hospital`,avg(`Billing Amount`) as avg_billingamount
from healthcare_dataset
group by  `Hospital`
order by avg_billingamount desc
limit 1;
-- Find the top 10 patients with the highest billing amounts.
select Name,sum(`Billing Amount`) as Total_BiliingAmount
from healthcare_dataset
group by Name
order by Total_BiliingAmount desc
limit 10;
-- Which doctor generates the highest total billing amount?
select `Doctor`,sum(`Billing Amount`) as Total_BillingAmount
from healthcare_dataset
group by  `Doctor`
order by Total_BillingAmount desc
limit 1;

-- Calculate the length of stay (in days) for each patient.
show columns from healthcare_dataset;
select Name,
datediff(`Discharge Date`,`Date of Admission`) AS STAY_DAY
FROM healthcare_dataset
 ;

-- What is the average hospital stay duration?
select 
avg(datediff(`Discharge Date`,`Date of Admission`)) AS stay_duration
FROM healthcare_dataset
 ;
-- Which month had the highest number of admissions?
select monthname(`Date of Admission`) as month_name,
count(*) as admission_count
from healthcare_dataset
group by monthname(`Date of Admission`)
order by admission_count desc
limit 1;
-- Which month had the highest total billing amount?
select monthname(`Date of Admission`) as month_name,
sum(`Billing Amount`) as total_billingamount
from healthcare_dataset
group by   monthname(`Date of Admission`)
order by  total_billingamount desc
limit 1;

-- Find patients whose stay duration is longer than the average stay duration.
select Name,datediff(`Discharge Date`,`Date of Admission`) as staydays
FROM healthcare_dataset 
where datediff(`Discharge Date`,`Date of Admission`)>(select avg(datediff(`Discharge Date`,`Date of Admission`)) AS stay_duration
from healthcare_dataset);


-- Which age group (0–18, 19–35, 36–60, 60+) has the highest number of patients?
SELECT
    CASE
        WHEN Age BETWEEN 0 AND 18 THEN '0-18'
        WHEN Age BETWEEN 19 AND 35 THEN '19-35'
        WHEN Age BETWEEN 36 AND 60 THEN '36-60'
        ELSE '60+'
    END AS age_group,
    COUNT(*) AS patient_count
FROM healthcare_dataset
GROUP BY age_group
ORDER BY patient_count DESC
LIMIT 1;

-- Which medical condition is most common among female patients?
select `Medical Condition`,COUNT(*) AS PATEINT_COUNT
from healthcare_dataset
where Gender='Female'
group by `Medical Condition`
order by  PATEINT_COUNT desc
limit 1;
-- Which medical condition is most common among male patients?
select `Medical Condition`,COUNT(*) AS PATEINT_COUNT
from healthcare_dataset
where Gender='Male'
group by `Medical Condition`
order by  PATEINT_COUNT desc
limit 1;
-- Compare average billing amounts across different insurance providers.
SELECT `Insurance Provider`,
       AVG(`Billing Amount`) AS avg_billing
FROM healthcare_dataset
GROUP BY `Insurance Provider`
ORDER BY avg_billing DESC;
-- Create a hospital performance report showing:
SELECT Hospital,
       COUNT(*) AS total_patients,
       SUM(`Billing Amount`) AS total_billing,
       AVG(`Billing Amount`) AS avg_billing,
       AVG(DATEDIFF(`Discharge Date`, `Date of Admission`)) AS avg_stay_days
FROM healthcare_dataset
GROUP BY Hospital
ORDER BY total_billing DESC;
-- Total Patients
SELECT count(*) AS TOTAL_PATEINT
FROM healthcare_dataset;
-- Total Billing
select sum(`Billing Amount`) as total_billing
from healthcare_dataset;
-- Average Billing
select avg(`Billing Amount`) as avg_billing
from healthcare_dataset;
-- Average Stay Duration
select avg(datediff(`Discharge Date`,`Date of Admission`) )as avg_stay_duration
from healthcare_dataset;
-- Total hospital
SELECT COUNT(DISTINCT Hospital) AS total_hospitals
FROM healthcare_dataset;

-- Total Doctors
SELECT COUNT(DISTINCT Doctor) AS total_doctors
FROM healthcare_dataset;

