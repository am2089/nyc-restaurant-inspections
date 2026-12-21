CREATE DATABASE nyc_inspections;

USE nyc_inspections;

CREATE TABLE raw_inspections (
	camis					VARCHAR(255),
    dba						VARCHAR(255),
    boro					VARCHAR(255),
    building				VARCHAR(255),
    street					VARCHAR(255),
    zipcode					VARCHAR(255),
    phone					VARCHAR(255),
    cuisine_description 	VARCHAR(255),
    inspection_date			VARCHAR(255),
	action					TEXT,
    violation_code			VARCHAR(255),
    violation_description	TEXT,
    critical_flag			VARCHAR(255),
    score					VARCHAR(255),
    grade					VARCHAR(255),
    grade_date				VARCHAR(255),
    record_date				VARCHAR(255),
    inspection_type			VARCHAR(255),
    latitude				VARCHAR(255),
    longitude				VARCHAR(255),
    community_board			VARCHAR(255),
    council_district		VARCHAR(255),
    census_tract			VARCHAR(255),
    bin						VARCHAR(255),
    bbl						VARCHAR(255),
    nta						VARCHAR(255),
    location				TEXT
);


