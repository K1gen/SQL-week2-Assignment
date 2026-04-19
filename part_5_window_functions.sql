-- ============================================
-- Section E: Window Functions
-- Name: [Your Name]
-- Date: [Current Date]
-- ============================================

-- Q1: ROW_NUMBER() - rank exam results from highest to lowest mark
SELECT 
    result_id,
    student_id,
    marks,
    ROW_NUMBER() OVER (ORDER BY marks DESC) AS row_num
FROM nairobi_academy.exam_results;

-- Q2: RANK() and DENSE_RANK() side by side comparison
SELECT 
    result_id,
    student_id,
    marks,
    RANK() OVER (ORDER BY marks DESC) AS rank_num,
    DENSE_RANK() OVER (ORDER BY marks DESC) AS dense_rank_num
FROM nairobi_academy.exam_results
ORDER BY marks DESC;

-- Q3: NTILE(3) - divide results into 3 performance bands
SELECT 
    result_id,
    marks,
    NTILE(3) OVER (ORDER BY marks DESC) AS performance_band
FROM nairobi_academy.exam_results
ORDER BY marks DESC;

-- Q4: AVG() OVER(PARTITION BY) - student's personal average
SELECT 
    student_id,
    marks,
    ROUND(AVG(marks) OVER (PARTITION BY student_id), 2) AS student_avg
FROM nairobi_academy.exam_results
ORDER BY student_id;

-- Q5: LAG() - compare with previous result for same student
-- Note: Students with only one exam will show NULL for previous_marks
SELECT 
    result_id,
    student_id,
    marks,
    LAG(marks, 1) OVER (PARTITION BY student_id ORDER BY exam_date) AS previous_marks,
    marks - LAG(marks, 1) OVER (PARTITION BY student_id ORDER BY exam_date) AS improvement
FROM nairobi_academy.exam_results
ORDER BY student_id, exam_date;