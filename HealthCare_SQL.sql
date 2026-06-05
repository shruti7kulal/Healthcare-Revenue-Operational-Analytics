CREATE DATABASE Healthcare_Analytics;
USE Healthcare_Analytics;

CREATE TABLE Healthcare_Dataset (
    Name VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Blood_Type VARCHAR(5),
    Medical_Condition VARCHAR(20),
    Date_of_Admission DATE,
    Doctor VARCHAR(50),
    Hospital VARCHAR(100),
    Insurance_Provider VARCHAR(30),
    Billing_Amount DECIMAL(12,2),
    Room_Number INT,
    Admission_Type VARCHAR(20),
    Discharge_Date DATE,
    Medication VARCHAR(30),
    Test_Results VARCHAR(20)
);

SELECT * FROM Healthcare_Dataset;

-- SQL Data Cleaning
-- Check Nulls
SELECT *
FROM healthcare_dataset
WHERE name IS NULL
   OR age IS NULL;
   
-- Duplicate Check
SELECT Name,
       Date_of_Admission,
       COUNT(*)
FROM healthcare_dataset
GROUP BY Name, Date_of_Admission
HAVING COUNT(*) > 1;

-- Length of Stay
-- Creates a new column
ALTER TABLE healthcare_dataset ADD Length_of_Stay INT;
UPDATE healthcare_dataset SET Length_of_Stay = DATEDIFF(Discharge_Date, Date_of_Admission);


-- SQL Business Analysis Queries
-- Total Revenue
SELECT
SUM(Billing_Amount) AS Total_Revenue
FROM healthcare_dataset;

-- Revenue by Medical Condition
SELECT
Medical_Condition,
ROUND(SUM(Billing_Amount),2) Revenue
FROM healthcare_dataset
GROUP BY Medical_Condition
ORDER BY Revenue DESC;

-- Revenue by Insurance Provider
SELECT
Insurance_Provider,
ROUND(SUM(Billing_Amount),2) Revenue
FROM healthcare_dataset
GROUP BY Insurance_Provider
ORDER BY Revenue DESC;

-- Average Stay by Admission Type
SELECT
Admission_Type,
ROUND(AVG(Length_of_Stay),2) Avg_Stay
FROM healthcare_dataset
GROUP BY Admission_Type;

-- Top Doctors by Patient Count
SELECT
Doctor,
COUNT(*) Patients
FROM healthcare_dataset
GROUP BY Doctor
ORDER BY Patients DESC
LIMIT 10;

-- Age Group Analysis
SELECT
CASE
    WHEN Age < 18 THEN 'Child'
    WHEN Age BETWEEN 18 AND 35 THEN 'Young Adult'
    WHEN Age BETWEEN 36 AND 60 THEN 'Adult'
    ELSE 'Senior'
END AS Age_Group,
COUNT(*) Patients
FROM healthcare_dataset
GROUP BY Age_Group;

-- Average Billing by Condition
SELECT
Medical_Condition,
ROUND(AVG(Billing_Amount),2) Avg_Bill
FROM healthcare_dataset
GROUP BY Medical_Condition
ORDER BY Avg_Bill DESC;

-- Revenue Trend Analysis
SELECT
YEAR(Date_of_Admission) AS Year,
MONTH(Date_of_Admission) AS Month,
SUM(Billing_Amount) Revenue
FROM healthcare_dataset
GROUP BY Year,Month
ORDER BY Year,Month ASC;
