-- Converting inspection_date from text to a real date?
SELECT inspection_date, STR_TO_DATE(inspection_date, '%m/%d/%Y') AS inspection_date_clean
FROM nyc_inspections.raw_inspections
LIMIT 10;

-- Rows that fail the date conversion
SELECT COUNT(*)
FROM nyc_inspections.raw_inspections
WHERE STR_TO_DATE(inspection_date, '%m/%d/%Y') IS NULL;

-- How many rows have a missing score
SELECT COUNT(*)
FROM nyc_inspections.raw_inspections
WHERE score = '';

-- Do Blank score become NULL instead of 0
SELECT score, CAST(NULLIF(score, "") AS SIGNED) AS score_clean
FROM nyc_inspections.raw_inspections
WHERE score = ''
LIMIT 5;

-- Preview: what will the clean table look like?
SELECT
	camis,
    NULLIF(dba, '') AS dba,
    NULLIF(boro, '0') AS boro,
    NULLIF(zipcode, '') AS zipcode,
    NULLIF(cuisine_description, '') AS cuisine_description,
    STR_TO_DATE(inspection_date, '%m/%d/%Y') AS inspection_date,
    NULLIF(inspection_type, '') AS inspection_type,
	NULLIF(action, '') AS action,
    NULLIF(violation_code, '') AS violation_code,
    NULLIF(violation_description, '') AS violation_description, 
    critical_flag,
    CAST(NULLIF(score, '') AS SIGNED) AS score,
    NULLIF(grade, '') AS grade,
    STR_TO_DATE(NULLIF(grade_date, ''), '%m/%d/%Y') AS grade_date
FROM nyc_inspections.raw_inspections
WHERE inspection_date <> '01/01/1900'
LIMIT 10;

-- Build the clean table from the raw table
CREATE TABLE nyc_inspections.clean_inspections AS
SELECT
	camis,
    NULLIF(dba, '') AS dba,
    NULLIF(boro, '0') AS boro,
    NULLIF(zipcode, '') AS zipcode,
    NULLIF(cuisine_description, '') AS cuisine_description,
    STR_TO_DATE(inspection_date, '%m/%d/%Y') AS inspection_date,
    NULLIF(inspection_type, '') AS inspection_type,
	NULLIF(action, '') AS action,
    NULLIF(violation_code, '') AS violation_code,
    NULLIF(violation_description, '') AS violation_description, 
    critical_flag,
    CAST(NULLIF(score, '') AS SIGNED) AS score,
    NULLIF(grade, '') AS grade,
    STR_TO_DATE(NULLIF(grade_date, ''), '%m/%d/%Y') AS grade_date
FROM nyc_inspections.raw_inspections
WHERE inspection_date <> '01/01/1900';

-- Does the clean table look correct
SELECT 	COUNT(*) AS total_rows,
		COUNT(score) AS rows_with_score,
        MIN(inspection_date) AS earliest_inspection,
        MAX(inspection_date) AS latest_inspection
FROM nyc_inspections.clean_inspections;


    