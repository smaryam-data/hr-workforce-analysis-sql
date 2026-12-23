-- Data Cleaning for Employee Table
SELECT *
FROM employees
LIMIT 10;
-- contains employee profile.

SELECT COUNT(DISTINCT emp_id) unique_employees,
COUNT(*) total_rows
FROM employees;
-- unique employee ID count matches total rows, indicating no duplicate or NULL employee IDs.

SELECT *
FROM employees
WHERE emp_id != TRIM(emp_id)
	OR full_name != TRIM(full_name)
	OR email != TRIM(email)
    OR dept_id != TRIM(dept_id)
    OR `position` != TRIM(`position`)
	OR gender != TRIM(gender)
    OR marital_status != TRIM(marital_status)
    OR education != TRIM(education)
    OR city != TRIM(city)
    OR `status` != TRIM(`status`)
	OR manager_id != TRIM(manager_id);
-- there are no leading or trailing spaces.

SELECT *
FROM employees
WHERE full_name LIKE '%  %'
	OR email LIKE '%  %'
    OR `position` LIKE '%  %';
-- there are no extra spaces in the middle.

ALTER TABLE employees
MODIFY COLUMN hire_date DATE,
MODIFY COLUMN birth_date DATE;
-- convert column data types to DATE because they were originally stored as text.

-- Data Cleaning for Department Tables
SELECT *
FROM departments
LIMIT 10;
-- contains department details.

SELECT COUNT(DISTINCT dept_id) unique_departments,
COUNT(*) total_rows
FROM departments;
-- unique department ID count matches total rows, indicating no duplicate or NULL department IDs.

SELECT *
FROM departments
WHERE dept_id != TRIM(dept_id)
	OR dept_name != TRIM(dept_name)
	OR division != TRIM(division)
    OR location != TRIM(location)
    OR head_emp_id != TRIM(head_emp_id);
-- there are no leading or trailing spaces.

SELECT *
FROM departments
WHERE dept_name LIKE '%  %'
	OR division LIKE '%  %'
    OR location LIKE '%  %';
-- there are no extra spaces in the middle.


-- 1. Total Recorded & Active Employees
SELECT COUNT(DISTINCT emp_id) active_employees
FROM employees
WHERE `status` = 'active';
-- active employees count.

SELECT COUNT(DISTINCT emp_id) total_employees
FROM employees;
-- total employees.


-- Employee Distribution by Department
SELECT d.dept_id,
d.dept_name,
e.emp_id,
e.full_name
FROM departments d
JOIN employees e
	ON d.dept_id = e.dept_id
    AND e.`status` = 'active'
ORDER BY d.dept_id,
e.emp_id;
-- active employee names in each department.

SELECT d.dept_id,
d.dept_name,
COUNT(e.emp_id) active_employees,
ROUND(COUNT(e.emp_id) * 100.0 / SUM(COUNT(e.emp_id)) OVER (), 2) pct_of_total,
DENSE_RANK() OVER (ORDER BY COUNT(e.emp_id) DESC) dept_rank
FROM departments d
LEFT JOIN employees e
	ON d.dept_id = e.dept_id
    AND e.`status` = 'active'
GROUP BY d.dept_id,
d.dept_name
ORDER BY active_employees DESC,
dept_name;
-- active employee distribution per department.