# Healthcare Revenue & Operational Analytics Dashboard

## Project Overview

The Healthcare Revenue & Operational Analytics Dashboard is a data analytics project developed using SQL and Power BI to analyze hospital revenue, patient demographics, operational performance, and healthcare trends.

The project focuses on transforming raw healthcare data into actionable insights through SQL-based data preparation and interactive Power BI dashboards.

## Objectives

- Analyze healthcare revenue performance.
- Monitor patient admissions and demographics.
- Evaluate average hospital stay duration.
- Identify top-performing hospitals and doctors.
- Understand revenue contribution by medical conditions and insurance providers.
- Assess patient risk categories and operational efficiency.

## Tools & Technologies

- SQL (Data Cleaning & Analysis)
- Power BI (Data Visualization)
- DAX (Measures & Calculated Columns)
- CSV Dataset

## Dataset Information

The dataset contains healthcare-related information including:

- Patient Details
- Age & Gender
- Medical Conditions
- Admission & Discharge Dates
- Doctors & Hospitals
- Insurance Providers
- Billing Amounts
- Medications
- Test Results

**Total Records:** 55,000+

## Data Cleaning Using SQL

Performed the following data preparation steps:

- Null value validation
- Duplicate record identification
- Length of Stay calculation
- Data quality verification

### Example

Created `Length_of_Stay` column using Admission Date and Discharge Date.

Verified missing values and duplicate records.

## SQL Business Analysis

Key business queries include:

1. Total Revenue Analysis
2. Revenue by Medical Condition
3. Revenue by Insurance Provider
4. Average Length of Stay by Admission Type
5. Top Doctors by Patient Count
6. Age Group Distribution Analysis
7. Average Billing Amount by Medical Condition
8. Revenue Trend Analysis

## Power BI Dashboard Structure

### Page 1: Revenue & Financial Performance

#### KPIs

- Total Revenue
- Total Patients
- Average Bill
- Revenue Per Patient

#### Visualizations

- Revenue Trend by Month/Quarter
- Revenue by Insurance Provider
- Top 10 Doctors by Revenue
- Top 10 Hospitals by Revenue
- Revenue by Medical Condition

#### Filters

- Admission Type
- Medical Condition
- Gender
- Date

### Page 2: Patient & Operational Analytics

#### KPIs

- Total Patients
- Average Stay
- High Risk Patients

#### Visualizations

- Patients by Risk Category
- Patients by Billing Category
- Patients by Age Group
- Average Stay by Admission Type
- Average Stay by Medical Condition
- Patients by Medical Condition & Gender
- Average Stay vs Total Revenue Scatter Analysis

#### Filters

- Patient Risk
- Age Group
- Admission Type
- Gender

## DAX Measures

Implemented DAX measures including:

- Total Revenue
- Total Patients
- Revenue Per Patient
- Revenue Contribution %
- Average Stay
- Average Bill

### Calculated Columns

- Length of Stay
- Patient Risk
- Billing Category
- Age Group

## Key Insights

- Identified major revenue-generating medical conditions.
- Analyzed insurance provider contributions to revenue.
- Evaluated hospital and doctor performance.
- Measured operational efficiency through length of stay.
- Segmented patients based on age groups and risk levels.
- Compared healthcare conditions using revenue and stay duration metrics.

## Project Outcome

This project demonstrates practical skills in:

- SQL Data Cleaning
- Business Analysis
- DAX Calculations
- Dashboard Design
- Data Storytelling
- Healthcare Analytics

The dashboard enables stakeholders to monitor financial performance and operational efficiency through an interactive reporting solution.


### Clone the Repository
```bash
git clone https://github.com/shruti7kulal/Healthcare-Revenue-Operational-Analytics.git
cd Healthcare-Revenue-Operational-Analytics
```

## Author
Shruti Kulal

---

## License
This project is for educational and portfolio purposes.