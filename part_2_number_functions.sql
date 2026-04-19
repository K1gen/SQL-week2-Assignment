-- ============================================
-- Section B: Number Functions
-- Name: [Your Name]
-- Date: [Current Date]
-- ============================================

-- Q1: Show marks with rounded, CEIL, and FLOOR operations
SELECT 
    result_id,
    marks,
    ROUND(marks::NUMERIC, 1) AS rounded_1_decimal,
    CEIL(marks / 10.0) * 10 AS rounded_up_to_10,
    FLOOR(marks / 10.0) * 10 AS rounded_down_to_10
FROM nairobi_academy.exam_results;

-- Q2: Summary statistics for exam_results
SELECT 
    COUNT(*) AS total_results,
    ROUND(AVG(marks), 2) AS average_mark,
    MAX(marks) AS highest_mark,
    MIN(marks) AS lowest_mark,
    SUM(marks) AS total_marks
FROM nairobi_academy.exam_results;

-- Q3: Apply 10% bonus to all marks
SELECT 
    result_id,
    marks AS original_marks,
    ROUND(marks * 1.10) AS boosted_mark
FROM nairobi_academy.exam_results;