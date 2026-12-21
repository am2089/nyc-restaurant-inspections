# NYC Restaurant Inspections: What Inspectors Cite Most

I analyzed NYC restaurant inspection data to find out which violations are cited the most by health inspectors.

Dashboard: [NYC Restaurant Inspections Dashboard](https://public.tableau.com/app/profile/andrew.muniz/viz/NYCRestaurantInspections_17977922227200/Dashboard1)

Tools: MySQL, Tableau Public

## Why I chose this project

I worked in restaurants in both New York and Los Angeles for 8+ years. I have dealt with health inspectors myself, and I noticed how they go through their inspection process, what is required on the restaurant side, and what a successful inspection looks like. I chose this project because I wanted to see in numbers what inspectors are really looking at closely.

## Questions

1. What are the 10 most common violations, and which are critical?
2. How much of what inspectors cite is paperwork vs food safety?
3. Do restaurants get cited for the same violation again?

## The data

The data comes from NYC Open Data, the dataset is called: [DOHMH New York City Restaurant Inspection Results](https://data.cityofnewyork.us/d/43nn-pn8j)

How big is it:

- 295,241 rows in the raw file
- 31,540 unique restaurants
- 291,094 rows after cleaning

The data covers 2007 to December 2026. Most of it is recent with a few old records.

A row in this data set means one violation from one inspection, not one inspection. An inspection with 3 violations shows up as 3 different rows.

## How I cleaned it

- While looking through the data I noticed some rows had the date 1/1/1900. Since this date is not possible, I did more research and checked the dataset's documentation which let me know that it was a placeholder for restaurants that were not inspected yet, so I removed them.
- 100 restaurants had a borough of "0" instead of a name, so I changed it to NULL (empty). The reason for this choice was that 0 pretends to be a real value, while NULL means "we don't know." Also, when showing this data to someone, they may get confused and think 0 is a sixth borough.
- 17,548 rows had a blank score. I changed blanks to NULL before turning scores into numbers, because otherwise blanks would count as 0, which is a perfect score.
- Everything loaded as text, so I converted inspection dates to real dates and scores to numbers. All the dates converted with 0 failures.
- I kept 14 of the 27 columns and dropped address details and city codes I didn't need.

## Findings

### 1. The most common violations aren't the most serious ones

- The most cited violation is 10F, non-food contact surfaces like walls, shelves, and ledges. It was cited 40,856 times, about 1.6 times as often as the second one, 08A (pest-friendly conditions, 24,808).
- The top 3 violations are all non-critical.
- 7 of the top 10 are critical, including food temperature, sanitizing, mice, flies, and a missing food safety certificate.
- I have personally seen a 10F violation not get fixed. At one restaurant I worked at, an inspector cited us because a windowsill in the kitchen above the dish pit was old and cracking, and debris had built up on it. The restaurant didn't fix it and got cited for the same violation when the inspector came back to re-inspect.

### 2. Paperwork is only 7% of violations, but it still matters

- 92.1% of violations are about food safety and the facility, 6.8% are paperwork and postings, and 1.1% are other rules.
- Even then, a missing Food Protection Certificate (04A) is flagged critical, the same level as mice.
- Health inspectors like to show up at the busiest time, like a weekend night, with no notice. They show their badge, and the first thing they say is "We need to see your paperwork." The manager would go into the back office and bring out a binder with all the documents ready to show.

### 3. The little things come back

- 27.3% of restaurant and violation pairs were cited again on a later inspection, about 1 in 4. This matches the windowsill story from the first finding.
- Non-critical violations repeat more often: 29.4% vs 26.0% for critical ones. The gap isn't huge, but it shows maintenance issues come back more than the serious food safety ones. For customers, that's not a bad thing, since the dangerous problems get fixed more often.
- Worst case: one restaurant was cited for pest-friendly conditions 11 times.
- In my experience, restaurants put off the little fixes because bigger things need attention first.

## Recommendations

If I were advising a restaurant manager, based on these findings, I would suggest:

- **Do a weekly walkthrough for the little things.** Encourage employees to wipe down any surface that may cleaning or to notify a manager if it needs deeper cleaning.
- **Keep a paperwork binder ready at all times.** Make sure to check all your employees that handle food have their food handlers card up to date. Keep in mind that inspectors usually like to pop in at busy times.
- **Fix items cited in the last inspection before the follow up inspection.**
- **Take pest problems seriously and take the necessary steps to prevent the spread and altogether.** Have your paperwork for pest control ready and up to date.

## Limitations

- The data only shows the date of each inspection, not the time, so I can't prove that inspectors come during busy times.
- The data covers 2007 to 2026, so a repeated violation might be the problem coming back years later, not one that was never fixed. The data can't tell those apart.
- The categories I chose were judgment calls. For example, a few sign violations in group 10 (like the wash-hands sign) stayed under facility, so the paperwork share may be slightly low.
- There are very few records from the earliest years, so the data mostly reflects recent inspections, not a full history.

## Files

- `sql/01_create_table.sql`: creates the database and the raw table
- `sql/02_load_data.sql`: loads the CSV into the raw table
- `sql/03_explore.sql`: queries I used to explore the data and find problems
- `sql/04_clean_table.sql`: tests each fix, then builds the clean table
- `sql/05_analysis.sql`: the queries that answer the three questions
- `results/`: query results exported as CSV for Tableau
- `inspections_dashboard.twb`: the Tableau workbook

The raw data file isn't included because it's too large for GitHub. You can download it from [NYC Open Data](https://data.cityofnewyork.us/d/43nn-pn8j).
