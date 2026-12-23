# hr-workforce-analysis-sql
Exploratory HR data analysis and employee headcount reporting using MySQL.

## Data Cleaning & Validation
Before running the analysis, I checked and cleaned the `employees` and `departments` tables:
- **Duplicate & NULL check:** `COUNT(DISTINCT emp_id)` and `COUNT(DISTINCT dept_id)` match the total row count in each table, confirming no duplicate or NULL IDs.
- **Whitespace check:** Checked text columns for leading/trailing spaces using `TRIM()` and extra middle spaces using `LIKE '%  %'`. None were found.
- **Data type formatting:** Converted `hire_date` and `birth_date` in the `employees` table from text to `DATE` format for accurate date-based handling.

## Analysis Overview
- **Total Recorded & Active Employees**
 Out of 500 employees in the table, 400 (80%) are active. I used these active records for the rest of the department analysis.
- **Employee Distribution by Department**
 I analyzed employee distribution by counting active headcount, calculating their percentage share, and ranking each department from highest to lowest headcount. The goal is to help HR easily see which teams make up the largest share of the workforce and spot any departments that are empty or might need more people.

## Key Findings
- Out of **500** total employees, **400** (**80%**) are active.
- **Customer Success** has the highest active headcount (41 employees, 10.33% of total).
- **Design** and **Product** are tied for the fewest active employees (19 employees each).
