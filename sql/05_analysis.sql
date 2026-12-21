-- What are the 10 most common violations?

SELECT violation_code,
	   violation_description,
       critical_flag,
       COUNT(*) as violation_count
FROM nyc_inspections.clean_inspections
WHERE violation_code IS NOT NULL
GROUP BY violation_code, violation_description, critical_flag
ORDER BY violation_count DESC
LIMIT 10;

--- What kinds of violations does each code group cover?
SELECT  LEFT(violation_code, 2) AS code_group,
		COUNT(*) 				AS violation_count,
        MIN(violation_description) AS example_description
FROM nyc_inspections.clean_inspections
WHERE violation_code IS NOT NULL
GROUP BY code_group
ORDER BY code_group;
        
-- How much of what inspectors cite is paperwork vs food safety?
SELECT
	CASE
		WHEN LEFT(violation_code, 2) IN ('15', '18', '20', '28')
			 OR violation_code = '04A' THEN 'Paperwork & postings'
		WHEN LEFT(violation_code, 2) in ('16', '19') THEN 'Other rules'
        ELSE 'Food safety & facility'
	END AS category,
    COUNT(*) AS violation_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS pct_of_total
FROM nyc_inspections.clean_inspections
WHERE violation_code IS NOT NULL
GROUP BY category
ORDER BY violation_count DESC;

-- For each restaurant, how many different inspections cited each violation?
SELECT camis,
	   violation_code,
       COUNT(DISTINCT inspection_date) AS times_cited
FROM nyc_inspections.clean_inspections
WHERE violation_code IS NOT NULL
GROUP BY camis, violation_code
ORDER BY times_cited DESC
LIMIT 20;

-- How many restaurants and violations pairs are there in total?
WITH violation_counts AS (
	SELECT camis,
		   violation_code,
           COUNT(DISTINCT inspection_date) AS times_cited
	FROM nyc_inspections.clean_inspections
    WHERE violation_code IS NOT NULL
    GROUP BY camis, violation_code
)
SELECT COUNT(*)
FROM violation_counts;

-- How many restaurant and violation pairs were cited 2 or more times?
WITH violation_counts AS (
	SELECT camis, 
		   violation_code,
           COUNT(DISTINCT inspection_date) AS times_cited
	FROM nyc_inspections.clean_inspections
    WHERE violation_code IS NOT NULL
    GROUP BY camis, violation_code
)
SELECT COUNT(*)
FROM violation_counts
WHERE times_cited >= 2;

-- Do non-critical violations get reapted more than critical ones?
WITH violation_counts AS (
	SELECT camis, 
		   violation_code,
           critical_flag,
           COUNT(DISTINCT inspection_date) AS times_cited
	FROM nyc_inspections.clean_inspections
    WHERE violation_code IS NOT NULL
    GROUP BY camis, violation_code, critical_flag
)
SELECT critical_flag,
	   COUNT(*) AS total,
       SUM(times_cited >= 2) AS repeated,
       ROUND(100 * SUM(times_cited >= 2) / COUNT(*), 1) AS pct_repeated
FROM violation_counts
GROUP BY critical_flag;
