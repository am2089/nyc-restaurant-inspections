LOAD DATA LOCAL INFILE '/Users/andrewmuniz/Desktop/Restaurant Project/data/inspections.csv'
INTO TABLE nyc_inspections.raw_inspections
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;