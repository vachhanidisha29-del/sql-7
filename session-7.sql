-- Q1. Batch-wise performance using GROUP BY


USE hrdb;

SELECT
batch,
COUNT(*) AS papers,
ROUND(AVG(marks_out_of_100), 1) AS avg_marks,
MAX(marks_out_of_100) AS best_mark
FROM class_marks
GROUP BY batch
ORDER BY avg_marks DESC;

-- Q2. Subject and batch groups using HAVING


SELECT
subject,
batch,
COUNT(*) AS papers,
ROUND(AVG(marks_out_of_100), 1) AS avg_marks
FROM class_marks
GROUP BY subject, batch
HAVING AVG(marks_out_of_100) >= 60
AND COUNT(*) >= 3;


-- Q3. Batch attendance after September 1


SELECT
batch,
COUNT(*) AS papers,
ROUND(AVG(attendance_pct), 1) AS avg_attendance
FROM class_marks
WHERE exam_date >= '2026-09-01'
GROUP BY batch
HAVING AVG(attendance_pct) > 70;


SELECT
batch,
COUNT(*) AS papers,
ROUND(AVG(attendance_pct), 1) AS avg_attendance
FROM class_marks
WHERE exam_date >= '2026-09-01'
GROUP BY batch
HAVING AVG(attendance_pct) > 70;


-- Q4. Topper students using GROUP BY and HAVING


SELECT
student_name,
COUNT(*) AS papers,
ROUND(AVG(marks_out_of_100), 2) AS avg_marks,
MAX(marks_out_of_100) AS best_mark
FROM class_marks
GROUP BY student_name
HAVING AVG(marks_out_of_100) >= 70
ORDER BY avg_marks DESC
LIMIT 5;





