# hr-workforce-analysis-sql
Exploratory HR data analysis and employee headcount reporting using MySQL.

## Data Cleaning & Validation
Before running the analysis, I checked and cleaned the `employees` and `departments` tables:
- **Duplicate & NULL check:** `COUNT(DISTINCT emp_id)` and `COUNT(DISTINCT dept_id)` match total row count in each table, confirming no duplicate or NULL rows.
- **Whitespace check:** Checked text columns for leading/trailing space using `TRIM()` and extra middle spaces using `LIKE '%  %'`. None were found.
- **Data type formatting:** Converted `hire_date` and `birth_date` in the `employees` table from text to `DATE` format for accurate date-based handling.
