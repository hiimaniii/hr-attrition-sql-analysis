# HR Attrition Analysis — SQL Portfolio Project

## Executive Summary

This project delivers a structured SQL-based analysis of employee attrition patterns using IBM's HR Analytics dataset. The analysis surfaces key workforce insights across compensation, department performance, and attrition drivers — providing the analytical foundation for data-driven talent retention decisions.
[data : https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset]
---

## Business Objectives

- Quantify attrition rates across departments, job roles, and travel frequencies
- Identify compensation disparities across organizational levels
- Isolate behavioral and structural predictors of employee turnover
- Deliver actionable insights to inform HR strategy and workforce planning

---

## Dataset

| Attribute | Detail |
|---|---|
| Source | IBM HR Analytics — Kaggle |
| Records | 1,470 employees |
| Features | 35 variables |
| Domain | Human Resources / People Analytics |

Key fields include: `Attrition`, `Department`, `JobRole`, `MonthlyIncome`, `OverTime`, `BusinessTravel`, `JobLevel`, `YearsAtCompany`

---

## Technical Environment

- **Database:** MySQL 8.0
- **Interface:** DB Fiddle / MySQL Workbench
- **Skills Demonstrated:** Aggregations, subqueries, CASE WHEN logic, window functions, GROUP BY / HAVING, multi-table logic

---

## Analytical Queries

### Q1 — Attrition Overview
> How many employees left the organization vs. remained?

```sql
SELECT Attrition, COUNT(*) AS total
FROM hr_attrition
GROUP BY Attrition;
```

**Insight:** Establishes the baseline attrition rate — a critical KPI for HR leadership reporting.

---

### Q2 — Compensation Benchmarking by Department
> Which departments command the highest average monthly compensation?

```sql
SELECT Department,
       ROUND(AVG(MonthlyIncome), 2) AS avg_salary
FROM hr_attrition
GROUP BY Department
ORDER BY avg_salary DESC;
```

**Insight:** Surfaces compensation disparities across business units, informing equitable pay structure decisions.

---

### Q3 — Attrition by Job Role
> Which roles are experiencing the highest voluntary turnover?

```sql
SELECT JobRole,
       COUNT(*) AS total_attrition
FROM hr_attrition
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY total_attrition DESC;
```

**Insight:** Identifies high-risk roles requiring targeted retention strategies or succession planning.

---

### Q4 — Above-Average Earners
> Which employees earn above the organizational income average?

```sql
SELECT Age, JobRole, Department, MonthlyIncome
FROM hr_attrition
WHERE MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM hr_attrition)
ORDER BY MonthlyIncome DESC;
```

**Insight:** Subquery-driven segmentation isolates top earners for compensation review and retention prioritization.

---

### Q5 — Attrition Rate by Travel Frequency
> Does business travel correlate with higher employee turnover?

```sql
SELECT BusinessTravel,
       COUNT(*) AS total_employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
       ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 1) AS attrition_rate_pct
FROM hr_attrition
GROUP BY BusinessTravel
ORDER BY attrition_rate_pct DESC;
```

**Insight:** Quantifies travel burden as an attrition driver — supporting policy decisions around travel load management.

---

### Q6 — Salary Distribution by Department
> How is compensation distributed across departments?

```sql
SELECT Department, JobRole, MonthlyIncome
FROM hr_attrition
ORDER BY Department, MonthlyIncome DESC;
```

**Insight:** Enables within-department pay equity analysis and highlights outliers for compensation review.

---

### Q7 — Workforce Profile by Job Level
> What is the average age and compensation at each organizational level?

```sql
SELECT JobLevel,
       ROUND(AVG(Age), 1) AS avg_age,
       ROUND(AVG(MonthlyIncome), 2) AS avg_salary,
       COUNT(*) AS total_employees
FROM hr_attrition
GROUP BY JobLevel
ORDER BY JobLevel;
```

**Insight:** Maps the organizational hierarchy by tenure and compensation — critical for workforce planning and promotion cadence analysis.

---

### Q8 — Overtime as an Attrition Driver
> Does mandatory overtime meaningfully increase attrition risk?

```sql
SELECT OverTime,
       COUNT(*) AS total_employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
       ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 1) AS attrition_rate_pct
FROM hr_attrition
GROUP BY OverTime;
```

**Insight:** Quantifies the attrition premium associated with overtime — a high-impact finding for workload policy and burnout mitigation initiatives.

---

## Key Findings

- Employees required to work overtime exhibit a materially higher attrition rate
- Frequent business travelers show elevated turnover vs. non-travelers
- Compensation varies significantly across departments at equivalent job levels
- Certain job roles (e.g. Sales Representative, Laboratory Technician) carry disproportionate attrition risk

---

## Skills Demonstrated

| SQL Concept | Applied In |
|---|---|
| GROUP BY + Aggregations | Q1, Q2, Q3, Q7 |
| CASE WHEN | Q5, Q8 |
| Subquery | Q4 |
| ORDER BY + Filtering | Q3, Q6 |
| Multi-metric aggregation | Q5, Q7, Q8 |

---

## About

Built as part of a data analytics portfolio targeting business intelligence and people analytics roles. Queries designed to reflect the kind of workforce analysis conducted at enterprise organizations — translating raw HR data into decision-ready insights.

**Author:** Himani Garg  
**LinkedIn:** (https://www.linkedin.com/in/himani-garg-0a94571b2/)
**Tools:** MySQL 8.0, DB Fiddle, GitHub
