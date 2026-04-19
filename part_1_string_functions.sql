-- ============================================
-- Section A: String Functions
-- Name: [Your Name]
-- Date: [Current Date]
-- ============================================

-- Q1: Display student full name in uppercase and city in lowercase
SELECT 
    UPPER(first_name || ' ' || last_name) AS upper_name,
    LOWER(city) AS lower_city
FROM nairobi_academy.students;

-- Q2: Show first name and its length, order longest to shortest
SELECT 
    first_name,
    LENGTH(first_name) AS name_length
FROM nairobi_academy.students
ORDER BY name_length DESC;

-- Q3: Show subject name, first 4 chars as short_name, and full length
SELECT 
    subject_name,
    LEFT(subject_name, 4) AS short_name,
    LENGTH(subject_name) AS name_length
FROM nairobi_academy.subjects;

-- Q4: Create student summary sentence
SELECT 
    first_name || ' ' || last_name || ' is in ' || class || ' and comes from ' || city AS student_summary
FROM nairobi_academy.students;