-- ============================================
-- HR Attrition Analysis — SQL Portfolio Project
-- Dataset: IBM HR Analytics (Kaggle)
-- Author: [Your Name]
-- ============================================

-- Q1: How many employees left vs stayed?
SELECT Attrition, COUNT(*) AS total
FROM hr_attrition
GROUP BY Attrition;

-- -----------------------------------------------

-- Q2: Average salary by department
-- Business Question: Which departments command the highest compensation?
SELECT Department,
       ROUND(AVG(MonthlyIncome), 2) AS avg_salary
FROM hr_attrition
GROUP BY Department
ORDER BY avg_salary DESC;

-- -----------------------------------------------

-- Q3: Which job roles have the most attrition?
-- Business Question: Which roles are experiencing the highest voluntary turnover?
SELECT JobRole,
       COUNT(*) AS total_attrition
FROM hr_attrition
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY total_attrition DESC;

-- -----------------------------------------------

-- Q4: Employees who earn above average salary
-- Business Question: Which employees earn above the organizational income average?
SELECT Age, JobRole, Department, MonthlyIncome
FROM hr_attrition
WHERE MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM hr_attrition)
ORDER BY MonthlyIncome DESC;

-- -----------------------------------------------

-- Q5: Attrition rate by business travel frequency
-- Business Question: Does business travel correlate with higher employee turnover?
SELECT BusinessTravel,
       COUNT(*) AS total_employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
       ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 1) AS attrition_rate_pct
FROM hr_attrition
GROUP BY BusinessTravel
ORDER BY attrition_rate_pct DESC;

-- -----------------------------------------------

-- Q6: Salary distribution by department
-- Business Question: How is compensation distributed across departments?
SELECT Department, JobRole, MonthlyIncome
FROM hr_attrition
ORDER BY Department, MonthlyIncome DESC;

-- -----------------------------------------------

-- Q7: Workforce profile by job level
-- Business Question: What is the average age and compensation at each organizational level?
SELECT JobLevel,
       ROUND(AVG(Age), 1) AS avg_age,
       ROUND(AVG(MonthlyIncome), 2) AS avg_salary,
       COUNT(*) AS total_employees
FROM hr_attrition
GROUP BY JobLevel
ORDER BY JobLevel;

-- -----------------------------------------------

-- Q8: Overtime impact on attrition
-- Business Question: Does overtime meaningfully increase attrition risk?
SELECT OverTime,
       COUNT(*) AS total_employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
       ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 1) AS attrition_rate_pct
FROM hr_attrition
GROUP BY OverTime;
