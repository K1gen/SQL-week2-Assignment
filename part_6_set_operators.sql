-- ============================================
-- Section F: SET Operators
-- Name: [Your Name]
-- Date: [Current Date]
-- ============================================

-- Q1: UNION - Unique cities from both students and patients
SELECT city FROM nairobi_academy.students
UNION
SELECT city FROM city_hospital.patients
ORDER BY city;

-- Q2: UNION ALL with source column - combine all names
SELECT 
    first_name AS name, 
    'Student' AS source
FROM nairobi_academy.students
UNION ALL
SELECT 
    full_name AS name, 
    'Patient' AS source
FROM city_hospital.patients
ORDER BY source, name;

-- Q3: INTERSECT - Cities that appear in BOTH tables
SELECT city FROM nairobi_academy.students
INTERSECT
SELECT city FROM city_hospital.patients
ORDER BY city;

-- Q4: UNION ALL - combine Student, Patient, and Doctor names
SELECT 
    first_name || ' ' || last_name AS name,
    'Student' AS source_label
FROM nairobi_academy.students
UNION ALL
SELECT 
    full_name AS name,
    'Patient' AS source_label
FROM city_hospital.patients
UNION ALL
SELECT 
    full_name AS name,
    'Doctor' AS source_label
FROM city_hospital.doctors
ORDER BY source_label, name;