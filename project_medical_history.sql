show databases;
USE project_medical_data_history;
SHOW TABLES;

-- 1. Show first name, last name, and gender of patients who's gender is 'M'
SELECT first_name, last_name, gender
FROM patients
WHERE gender = 'M';

-- 2. Show first name and last name of patients who does not have allergies.
SELECT first_name, last_name
FROM patients
WHERE allergies IS NULL;

-- 3. Show first names that start with the letter C.
SELECT first_name
FROM patients
WHERE first_name LIKE 'C%';

-- 4. Show first name and last name of patients whose weight is between 100 and 120 inclusive.
SELECT first_name, last_name
FROM patients
WHERE weight BETWEEN 100 AND 120;

-- 5. Replace NULL values in the allergies column with 'NKA'.
SELECT
    patient_id,
    first_name,
    last_name,
    COALESCE(allergies, 'NKA') AS allergies
FROM patients;

-- 6. Concatenate first name and last name into one column.
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM patients;


-- 7. Show first name, last name, and full province name of each patient.
SELECT
    p.first_name,
    p.last_name,
    pr.province_name
FROM patients p
JOIN province_names pr
    ON p.province_id = pr.province_id;


-- 8. Count patients born in 2010.
SELECT COUNT(*) AS total_patients
FROM patients
WHERE YEAR(birth_date) = 2010;


-- 9. Show the first name, last name, and height of the tallest patient.
SELECT first_name, last_name, height
FROM patients
WHERE height = (
    SELECT MAX(height)
    FROM patients
);


-- 10. Show all columns for the specified patient IDs.
SELECT *
FROM patients
WHERE patient_id IN (1, 45, 534, 879, 1000);


-- 11. Show the total number of admissions.
SELECT COUNT(*) AS total_admissions
FROM admissions;


-- 12. Show admissions where the patient was admitted and discharged on the same day.
SELECT *
FROM admissions
WHERE admission_date = discharge_date;


-- 13. Count admissions for patient ID 579.
SELECT COUNT(*) AS total_admissions
FROM admissions
WHERE patient_id = 579;


-- 14. Show unique cities of patients in province NS.
SELECT DISTINCT city
FROM patients
WHERE province_id = 'NS';


-- 15. Find patients taller than 160 and weighing more than 70.
SELECT first_name, last_name, birth_date
FROM patients
WHERE height > 160
  AND weight > 70;


-- 16. Show unique birth years in ascending order.
SELECT DISTINCT YEAR(birth_date) AS birth_year
FROM patients
ORDER BY birth_year ASC;


-- 17. Show first names that occur only once.
SELECT first_name
FROM patients
GROUP BY first_name
HAVING COUNT(*) = 1;


-- 18. Show patients whose first name starts and ends with S and has at least six characters.
SELECT patient_id, first_name
FROM patients
WHERE first_name LIKE 'S____S%'
  AND LENGTH(first_name) >= 6;


-- 19. Show patient ID, first name, and last name for patients diagnosed with Dementia.
SELECT DISTINCT
    p.patient_id,
    p.first_name,
    p.last_name
FROM patients p
JOIN admissions a
    ON p.patient_id = a.patient_id
WHERE a.diagnosis = 'Dementia';


-- 20. Display every patient's first name, ordered by name length and then alphabetically.
SELECT first_name
FROM patients
ORDER BY LENGTH(first_name) ASC, first_name ASC;


-- 21. Show male and female patient counts in the same row.
SELECT
    SUM(gender = 'M') AS male_patients,
    SUM(gender = 'F') AS female_patients
FROM patients;


-- 22. Same query as Question 21.
SELECT
    SUM(gender = 'M') AS male_patients,
    SUM(gender = 'F') AS female_patients
FROM patients;


-- 23. Find patients admitted multiple times for the same diagnosis.
SELECT patient_id, diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(*) > 1;


-- 24. Show each city and its patient count, ordered from highest to lowest.
SELECT city, COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC, city ASC;


-- 25. Show first name, last name, and role for every patient or doctor.
SELECT
    first_name,
    last_name,
    'Patient' AS role
FROM patients

UNION ALL

SELECT
    first_name,
    last_name,
    'Doctor' AS role
FROM doctors;


-- 26. Show allergies ordered by popularity, excluding NULL values.
SELECT allergies, COUNT(*) AS total_patients
FROM patients
WHERE allergies IS NOT NULL
GROUP BY allergies
ORDER BY total_patients DESC;


-- 27. Show patients born in the 1970s, starting with the earliest birth date.
SELECT first_name, last_name, birth_date
FROM patients
WHERE YEAR(birth_date) BETWEEN 1970 AND 1979
ORDER BY birth_date ASC;


-- 28. Display last name in uppercase followed by first name in lowercase, separated by a comma. Order by first name descending.
SELECT CONCAT(
    UPPER(last_name),
    ',',
    LOWER(first_name)
) AS full_name
FROM patients
ORDER BY first_name DESC;


-- 29. Show province IDs where the total patient height is at least 7,000.
SELECT
    province_id,
    SUM(height) AS total_height
FROM patients
GROUP BY province_id
HAVING SUM(height) >= 7000;


-- 30. Find the difference between the largest and smallest weight for patients with last name Maroni.
SELECT
    MAX(weight) - MIN(weight) AS weight_difference
FROM patients
WHERE last_name = 'Maroni';


-- 31. Show days of the month (1–31) and the number of admissions on each day, including days with zero admissions.
SELECT
    DAY(admission_date) AS day_number,
    COUNT(*) AS total_admissions
FROM admissions
GROUP BY DAY(admission_date)
ORDER BY total_admissions DESC, day_number ASC;


-- 32. Group patients by weight range and count patients in each group.
SELECT
    FLOOR(weight / 10) * 10 AS weight_group,
    COUNT(*) AS total_patients
FROM patients
GROUP BY weight_group
ORDER BY weight_group DESC;


-- 33. Show patient ID, weight, height, and obesity status as 0 or 1.
SELECT
    patient_id,
    weight,
    height,
    CASE
        WHEN weight / POWER(height / 100.0, 2) >= 30 THEN 1
        ELSE 0
    END AS isObese
FROM patients;


-- 34. Show patients diagnosed with Epilepsy whose attending doctor is named Lisa, including the doctor's specialty.
SELECT DISTINCT
    p.patient_id,
    p.first_name,
    p.last_name,
    d.specialty
FROM patients p
JOIN admissions a
    ON p.patient_id = a.patient_id
JOIN doctors d
    ON a.attending_doctor_id = d.doctor_id
WHERE a.diagnosis = 'Epilepsy'
  AND d.first_name = 'Lisa';



