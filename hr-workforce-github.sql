SELECT *
FROM employees
LIMIT 10;
-- intinya ini seputar biodata karyawan sih ya

-- 1st mission: Berapa total karyawan unik yang tercatat? (mencari total emp_id)
SELECT TRIM(emp_id),
COUNT(DISTINCT emp_id)
FROM employees
GROUP BY TRIM(emp_id)
HAVING COUNT(DISTINCT emp_id) > 1;

SELECT emp_id
FROM employees
WHERE emp_id != TRIM(emp_id);
-- ngecek sebenernya ada data yg ada spasinya di ujunng2 apa ga

SELECT COUNT(DISTINCT emp_id),
COUNT(*)
FROM employees;
/* KESIMPULAN:
Query ini dipakai untuk mengecek apakah jumlah ID karyawan unik sama dengan total baris data.
Hasilnya sama-sama 500, artinya tidak ada emp_id yang duplikat atau kosong (NULL). */

-- mission 2: Pesebaran karyawan perdepartemen
SELECT COUNT(*),
COUNT(DISTINCT dept_id)
FROM departments;

SELECT TRIM(dept_id),
COUNT(*),
COUNT(DISTINCT dept_id)
FROM departments
GROUP BY TRIM(dept_id)
HAVING COUNT(DISTINCT dept_id) > 1;

SELECT dept_id
FROM departments
WHERE dept_id != TRIM(dept_id);

-- setelah cek, kita lansung eksekusi mission 2 yh
SELECT e.emp_id,
e.full_name,
d.dept_name,
d.dept_id
FROM employees e
LEFT JOIN departments d
	ON d.dept_id = e.dept_id;
-- melihat siapa aja yg ada di departemen tsb

SELECT COUNT(DISTINCT dept_name)
FROM departments;
-- ada 15 departments

SELECT d.dept_name,
d.dept_id,
COUNT(e.emp_id)
FROM departments d
LEFT JOIN employees e
	ON d.dept_id = e.dept_id
GROUP BY d.dept_name,
d.dept_id;
-- final tabel pesebaran jumlah karyawan each departments

SELECT d.dept_id,
dept_name,
COUNT(e.emp_id) 'active_employees'
FROM departments d
LEFT JOIN employees e
	ON d.dept_id = e.dept_id
    AND e.`status` = 'active'
GROUP BY  d.dept_id,
dept_name
ORDER BY dept_id;
-- ini hitung jumlah karyawan yg aktif aja


-- mission 3: Apakah ada anomali data?
SELECT *
FROM departments
WHERE dept_id != TRIM(dept_id)
	OR dept_name!= TRIM(dept_name)
	OR division!= TRIM(division)
    OR location!= TRIM(location)
    OR head_emp_id!= TRIM(head_emp_id)
    OR annual_budget_idr!= TRIM(annual_budget_idr);
-- aman

SELECT *
FROM departments
LIMIT 10;
-- aman sih berhubung cuma ada 15 rows, so yeah it's easy peasy man, aamiin

SELECT *
FROM employees
LIMIT 5;

SELECT *
FROM employees
WHERE emp_id != TRIM(emp_id)
	OR full_name!= TRIM(full_name)
	OR email!= TRIM(email)
    OR dept_id!= TRIM(dept_id)
    OR `position`!= TRIM(`position`)
    OR hire_date!= TRIM(hire_date)
	OR birth_date!= TRIM(birth_date)
	OR gender!= TRIM(gender)
    OR marital_status!= TRIM(marital_status)
    OR education!= TRIM(education)
    OR city!= TRIM(city);

SELECT *
FROM employees
WHERE `status` != TRIM(`status`)
	OR manager_id!= TRIM(manager_id);
-- aman. btw ini dipisah krn ngelag cug
-- krn data ini ada 500 rows, dan kita ga tau ada 

-- harusnya, ga boleh ngubah data asli yh, tapi krn ini data ga akan bertambah lagi dan yaudah lah ya kerjain aja
ALTER TABLE employees
MODIFY COLUMN hire_date DATE,
MODIFY COLUMN birth_date DATE;

-- ngecek spasi acak yg kemungkinan ada di tengah
SELECT *
FROM employees
WHERE full_name LIKE '%  %'
	OR email LIKE '%  %'
    OR `position` LIKE '%  %';
-- AMAN YA ALLAH

SELECT *
FROM employees
WHERE full_name LIKE ' %'
	OR email LIKE ' %'
    OR `position` LIKE ' %';