Step 1: Create Database
CREATE DATABASE hr_analytics;
USE hr_analytics;

Step 2: Import Dataset
USE hr_analytics;
GO

SELECT name
FROM sys.databases
WHERE name = 'hr_analytics';

Step 3: Data Understanding
SELECT TOP 10 *
FROM HR_Employee_Attrition;

Total Records
SELECT COUNT(*) AS total_records
FROM HR_Employee_Attrition;

Step 4: Data Quality Checks
Check Null Values
SELECT
SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS age_nulls,
SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS department_nulls,
SUM(CASE WHEN JobRole IS NULL THEN 1 ELSE 0 END) AS role_nulls
FROM HR_Employee_Attrition;

Check Duplicates
SELECT EmployeeNumber,
COUNT(*) AS duplicate_count
FROM HR_Employee_Attrition
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;

Step 5: KPI Queries
Total Employees
SELECT COUNT(*) AS total_employees
FROM HR_Employee_Attrition;

Attrition Count
SELECT COUNT(*) AS attrition_count
FROM HR_Employee_Attrition
WHERE Attrition='Yes';

Attrition Rate
SELECT
ROUND(
COUNT(CASE WHEN Attrition='Yes' THEN 1 END)
*100.0/COUNT(*),2
) AS attrition_rate
FROM HR_Employee_Attrition;

Step 6: Business Analysis
Department-wise Attrition
SELECT
Department,
COUNT(*) AS employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS attrition_count
FROM HR_Employee_Attrition
GROUP BY Department
ORDER BY attrition_count DESC;

Job Role Attrition
SELECT
JobRole,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS attrition_count
FROM HR_Employee_Attrition
GROUP BY JobRole
ORDER BY attrition_count DESC;

Overtime Impact
SELECT
OverTime,
COUNT(*) AS employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS attrition_count
FROM HR_Employee_Attrition
GROUP BY OverTime;

Salary Analysis
SELECT
Attrition,
ROUND(AVG(MonthlyIncome),2) AS avg_salary
FROM HR_Employee_Attrition
GROUP BY Attrition;

Experience Analysis
SELECT
Attrition,
ROUND(AVG(YearsAtCompany),2) AS avg_years
FROM HR_Employee_Attrition
GROUP BY Attrition


Department-wise Attrition Rate
    Department,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS AttritionCount,
    ROUND(
        SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),2
    ) AS AttritionRate
FROM HR_Employee_Attrition
GROUP BY Department
ORDER BY AttritionRate DESC;

Gender-wise Attrition
SELECT
    Gender,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS AttritionCount
FROM HR_Employee_Attrition
GROUP BY Gender;

Education-wise Attrition
SELECT
    EducationField,
    COUNT(*) AS Employees,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS AttritionCount
FROM HR_Employee_Attrition
GROUP BY EducationField
ORDER BY AttritionCount DESC;

Job Satisfaction vs Attrition
SELECT
    JobSatisfaction,
    COUNT(*) AS Employees,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS AttritionCount
FROM HR_Employee_Attrition
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

Work-Life Balance vs Attrition
SELECT
    WorkLifeBalance,
    COUNT(*) AS Employees,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS AttritionCount
FROM HR_Employee_Attrition
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;

Top 5 Highest Attrition Job Roles
SELECT TOP 5
    JobRole,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS AttritionCount
FROM HR_Employee_Attrition
GROUP BY JobRole

Average Salary by Department
SELECT
    Department,
    ROUND(AVG(MonthlyIncome),2) AS AvgSalary
FROM HR_Employee_Attrition
GROUP BY Department
ORDER BY AvgSalary DESC;


ORDER BY AttritionCount DESC;