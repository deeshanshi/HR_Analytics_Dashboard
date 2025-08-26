DROP TABLE IF EXISTS hr_employees;
CREATE TABLE hr_employees (
    Age INT,
    Attrition VARCHAR(10),
    BusinessTravel VARCHAR(50),
    DailyRate INT,
    Department VARCHAR(50),
    DistanceFromHome INT,
    Education INT,
    EducationField VARCHAR(50),
    EmployeeCount INT,
    EmployeeNumber INT,
    EnvironmentSatisfaction INT,
    Gender VARCHAR(10),
    HourlyRate INT,
    JobInvolvement INT,
    JobLevel INT,
    JobRole VARCHAR(100),
    JobSatisfaction INT,
    MaritalStatus VARCHAR(20),
    MonthlyIncome INT,
    MonthlyRate INT,
    NumCompaniesWorked INT,
    Over18 VARCHAR(5),
    OverTime VARCHAR(5),
    PercentSalaryHike INT,
    PerformanceRating INT,
    RelationshipSatisfaction INT,
    StandardHours INT,
    StockOptionLevel INT,
    TotalWorkingYears INT,
    TrainingTimesLastYear INT,
    WorkLifeBalance INT,
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    YearsWithCurrManager INT
);

SELECT COUNT(*) FROM hr_employees;

SELECT * FROM hr_employees LIMIT 10;

SELECT DISTINCT Department FROM hr_employees;

SELECT DISTINCT JobRole FROM hr_employees;

SELECT DISTINCT Attrition FROM hr_employees;

-- Total Employees
SELECT COUNT(*) AS total_employees FROM hr_employees;

-- Employees who left
SELECT COUNT(*) FILTER (WHERE Attrition = 'Yes') AS employees_left FROM hr_employees;

-- Attrition Rate
SELECT 
    ROUND(100.0 * COUNT(*) FILTER (WHERE Attrition = 'Yes') / COUNT(*), 2) AS attrition_rate
FROM hr_employees;

-- Total employees
SELECT COUNT(*) AS total_employees FROM hr_employees;

-- Active vs Attrition
SELECT Attrition, COUNT(*) AS count
FROM hr_employees
GROUP BY Attrition;

-- Gender Distribution
SELECT Gender, COUNT(*) AS total
FROM hr_employees
GROUP BY Gender;

-- Average Age & Monthly Income
SELECT ROUND(AVG(Age),1) AS avg_age,
       ROUND(AVG("monthlyincome"),2) AS avg_salary
FROM hr_employees;

-- Attrition rate
SELECT 
    ROUND(100.0 * COUNT(*) FILTER (WHERE Attrition='Yes') / COUNT(*), 2) AS attrition_rate
FROM hr_employees;

-- Attrition by Department
SELECT Department,
       COUNT(*) AS total_employees,
       COUNT(*) FILTER (WHERE Attrition='Yes') AS employees_left,
       ROUND(100.0 * COUNT(*) FILTER (WHERE Attrition='Yes') / COUNT(*),2) AS attrition_pct
FROM hr_employees
GROUP BY Department
ORDER BY attrition_pct DESC;

-- Attrition by Job Role
SELECT JobRole,
       COUNT(*) FILTER (WHERE Attrition='Yes') AS employees_left,
       ROUND(100.0 * COUNT(*) FILTER (WHERE Attrition='Yes') / COUNT(*),2) AS attrition_pct
FROM hr_employees
GROUP BY JobRole
ORDER BY attrition_pct DESC;

-- Attrition by Gender
SELECT Gender,
       COUNT(*) FILTER (WHERE Attrition='Yes') AS employees_left,
       ROUND(100.0 * COUNT(*) FILTER (WHERE Attrition='Yes') / COUNT(*),2) AS attrition_pct
FROM hr_employees
GROUP BY Gender;

-- Attrition by Overtime
SELECT OverTime,
       COUNT(*) FILTER (WHERE Attrition='Yes') AS employees_left,
       ROUND(100.0 * COUNT(*) FILTER (WHERE Attrition='Yes') / COUNT(*),2) AS attrition_pct
FROM hr_employees
GROUP BY OverTime;

-- Attrition by Work-Life Balance
SELECT "worklifebalance",
       COUNT(*) FILTER (WHERE Attrition='Yes') AS employees_left,
       ROUND(100.0 * COUNT(*) FILTER (WHERE Attrition='Yes') / COUNT(*),2) AS attrition_pct
FROM hr_employees
GROUP BY "worklifebalance"
ORDER BY attrition_pct DESC;

-- Attrition by Years at Company
SELECT "yearsatcompany",
       COUNT(*) FILTER (WHERE Attrition='Yes') AS employees_left
FROM hr_employees
GROUP BY "yearsatcompany"
ORDER BY "yearsatcompany";

-- Attrition by Education Field
SELECT "educationfield",
       COUNT(*) FILTER (WHERE Attrition='Yes') AS employees_left,
       ROUND(100.0 * COUNT(*) FILTER (WHERE Attrition='Yes') / COUNT(*),2) AS attrition_pct
FROM hr_employees
GROUP BY "educationfield"
ORDER BY attrition_pct DESC;

-- Promotion Wait Time
SELECT "yearssincelastpromotion",
       COUNT(*) FILTER (WHERE Attrition='Yes') AS employees_left
FROM hr_employees
GROUP BY "yearssincelastpromotion"
ORDER BY "yearssincelastpromotion";

-- Salary vs Attrition
SELECT
    CASE 
        WHEN "monthlyincome" < 3000 THEN 'Low'
        WHEN "monthlyincome" BETWEEN 3000 AND 7000 THEN 'Medium'
        ELSE 'High'
    END AS salary_band,
    COUNT(*) FILTER (WHERE Attrition='Yes') AS employees_left,
    ROUND(100.0 * COUNT(*) FILTER (WHERE Attrition='Yes') / COUNT(*),2) AS attrition_pct
FROM hr_employees
GROUP BY salary_band
ORDER BY attrition_pct DESC;

-- Average Salary by Job Role
SELECT JobRole,
       ROUND(AVG("monthlyincome"),2) AS avg_salary
FROM hr_employees
GROUP BY JobRole
ORDER BY avg_salary DESC;
