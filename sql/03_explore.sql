-- first look through the data
SELECT *
FROM nyc_inspections.raw_inspections
LIMIT 10;

-- rows with placeholder data  = not inspected yet (4,147)
SELECT COUNT(*)
FROM nyc_inspections.raw_inspections
WHERE inspection_date = '01/01/1900';

-- total unique restraunts (31,540)
SELECT COUNT(DISTINCT camis)
FROM nyc_inspections.raw_inspections;

-- restaurants with unknown borough (100)
SELECT COUNT(DISTINCT camis)
FROM nyc_inspections.raw_inspections
WHERE boro = '0';

-- unknown borough and not inspected yet (78)
SELECT COUNT(DISTINCT camis)
FROM nyc_inspections.raw_inspections
WHERE boro = '0'
	AND inspection_date = '01/01/1900';
    
-- restaurants with unknown borough
SELECT boro, COUNT(DISTINCT CAMIS)
FROM nyc_inspections.raw_inspections
GROUP BY boro;

-- Shows the boroughs from the most restaurants to the fewest
SELECT boro, COUNT(DISTINCT CAMIS) AS restaurant_count  
FROM nyc_inspections.raw_inspections
GROUP BY boro
ORDER BY restaurant_count DESC;

-- The 10 most common cuisines in NYC, by number of restaurants
SELECT cuisine_description, COUNT(DISTINCT camis) AS restaurant_cuisine
FROM nyc_inspections.raw_inspections
GROUP BY cuisine_description
ORDER BY restaurant_cuisine DESC
LIMIT 10;

-- The amount of restaurants that have a blank cuisine and placeholder date
SELECT COUNT(DISTINCT camis)
FROM nyc_inspections.raw_inspections
WHERE cuisine_description = ''
	AND inspection_date = '01/01/1900';
    
-- The values that appear in the grade column, and how many rows have each one

SELECT grade, COUNT(*) AS row_count 
FROM nyc_inspections.raw_inspections
GROUP BY grade
ORDER BY row_count DESC;

-- Values that appear in the cricial flag column, and how many rows have each one
SELECT critical_flag, COUNT(*) AS row_count 
FROM nyc_inspections.raw_inspections
GROUP BY critical_flag
ORDER BY row_count DESC;




