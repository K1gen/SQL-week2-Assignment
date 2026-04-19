-- ============================================
-- Section C: Date & Time Functions
-- Name: [Your Name]
-- Date: [Current Date]
-- ============================================

-- Q1: Extract birth year, month, and day from date_of_birth
SELECT 
    first_name,
    EXTRACT(YEAR FROM date_of_birth) AS birth_year,
    EXTRACT(MONTH FROM date_of_birth) AS birth_month,
    EXTRACT(DAY FROM date_of_birth) AS birth_day
FROM nairobi_academy.students;

-- Q2: Show student age in complete years, order oldest to youngest
SELECT 
    first_name || ' ' || last_name AS full_name,
    date_of_birth,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) AS age_years
FROM nairobi_academy.students
ORDER BY age_years DESC;

-- Q3: Format exam date as 'Friday, 15th March 2024'
SELECT 
    exam_date,
    TO_CHAR(exam_date, 'FMDay, DDth Month YYYY') AS formatted_date
FROM nairobi_academy.exam_results;