# hr-workforce-analysis-sql
Exploratory HR analysis using MySQL on a public HR dataset from [Ngulik Data](https://ngulikdata.com/datasets/adyaraksa-hr) (`employees` and `departments` tables), focusing on data validation, active headcount, and department distribution.

## Data Cleaning & Validation
- Verified there are no duplicate or NULL values in `emp_id`.
- Checked text columns for extra spaces using `TRIM()` and `LIKE '%  %'` (none found).
- Converted `hire_date` and `birth_date` from text to `DATE` format.

## Analysis Overview
- **Headcount Overview:**
Out of 500 employees in the table, 400 (80%) are active. Only 397 appear in the department breakdown because 3 active employees (`Surya Hartono`, `Rama Halim`, and `Bagus Yulianto`) don't have a matching `dept_id` in `departments`.
- **Employee Distribution by Department:**
Using the 397 mapped active employees, I counted headcount per department, calculated each team's percentage share, and ranked them from highest to lowest to identify the largest teams and check for any empty departments.
- **Data Discrepancy Audit:**
I used a `LEFT JOIN` and `IS NULL` filter to isolate the 3 unmatched active employees, then inspected their full rows. To avoid making assumptions, I kept the raw data unchanged instead of editing or guessing their missing departments.

## Key Findings
- Out of **500** total employees, **400** (**80%**) are active.
- Only **397** mapped active employees are included in the department breakdown.
- **Customer Success** has the highest active headcount (41 employees, 10.33%).
- **Design** and **Product** are tied for the fewest active employees (19 employees each).

## Recommendations
- Coordinate with the HR team to check and update the `dept_id` for Surya Hartono, Rama Halim, and Bagus Yulianto so department headcount reports are 100% accurate.
- Add a `FOREIGN KEY` constraint on the `dept_id` column in the `employees` table so the system rejects invalid department IDs and prevents similar data errors in the future.
- Review the workload in each department alongside company business targets, as these numbers serve as a useful basis for HR capacity planning.
