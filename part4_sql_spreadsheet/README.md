
# Part 4 - SQL and Spreadsheet Analysis

## Project Name
TrendPulse: What's Actually Trending Right Now

## Overview
This part analyses YouTube trending video statistics using SQLite,
Python, Pandas, and Microsoft Excel-compatible workbook files.

The dataset contains trending records from GB, US, and IN.

## Folder Structure

```text
part4_sql_spreadsheet/
|
|-- data/
|   |-- categories.csv
|   |-- videos.csv
|   |-- trending_records.csv
|
|-- trendpulse.db
|-- trendpulse_part4.sql
|-- trendpulse_part4_analysis.xlsx
|-- README.md
```

## Database Design

Three related tables were created.

### 1. categories
- category_id: Primary key
- category_name: Category name

### 2. videos
- video_id: Primary key
- title: Video title
- channel_title: Channel name
- category_id: Foreign key
- publish_time: Publication timestamp

### 3. trending_records
- record_id: Primary key
- video_id: Foreign key
- country: Country code
- trending_date: Trending date
- views: View count
- likes: Like count
- dislikes: Dislike count
- comment_count: Comment count

## Database Row Counts

| Table | Rows |
|---|---:|
| categories | 17 |
| videos | 14,699 |
| trending_records | 46,000 |

SQLite was used as an alternative to MySQL Workbench.
The database file was created using Python sqlite3.

## SQL Queries

Eight SQL queries were executed.

### Query 1: DISTINCT
Finds the unique countries in the dataset.

```sql
SELECT DISTINCT country FROM trending_records;
```

Result: GB, US, IN.

### Query 2: ORDER BY and LIMIT
Finds the ten most-viewed trending records.

```sql
SELECT video_id, country, views AS total_views
FROM trending_records
ORDER BY views DESC
LIMIT 10;
```

### Query 3: WHERE
Finds records with more than one million views.

```sql
SELECT video_id, country, views, likes
FROM trending_records
WHERE views > 1000000
ORDER BY views DESC
LIMIT 10;
```

### Query 4: GROUP BY and Aggregates
Calculates record count, average views, and total views by country.

```sql
SELECT country, COUNT(*) AS total_records,
AVG(views) AS average_views, SUM(views) AS total_views
FROM trending_records
GROUP BY country
ORDER BY average_views DESC;
```

Results:

| Country | Records | Average Views | Total Views |
|---|---:|---:|---:|
| GB | 15,000 | 1,584,041 | 23,760,619,750 |
| US | 16,000 | 1,013,904 | 16,222,470,043 |
| IN | 15,000 | 952,101 | 14,281,511,461 |

### Query 5: HAVING
Finds countries with average views above one million.

Result: GB and US.

### Query 6: INNER JOIN
Combines trending records with video details and category names.
Only matching video records are returned.

### Query 7: LEFT JOIN
Keeps all videos and displays matching category details when available.

### Query 8: RIGHT JOIN
Keeps all categories, including categories without matching videos.
SQLite version 3.45.1 supports RIGHT JOIN.

## Why Different JOIN Types Were Used

- INNER JOIN: To retrieve records with matching video details.
- LEFT JOIN: To retain every video, even when category details are missing.
- RIGHT JOIN: To retain every category, even when no video belongs to it.

## Excel Workbook

File: trendpulse_part4_analysis.xlsx

The workbook contains four sheets.

### 1. Records
- Contains 46,000 trending records.
- Sorted by views in descending order.
- Filters enabled.
- Top 10% views conditional formatting applied.

### 2. Categories
Contains category IDs and category names for lookup.

The Records sheet uses VLOOKUP to map category IDs to category names.

Formula:
`=IFERROR(VLOOKUP(K2,Categories!$A$2:$B$18,2,FALSE),"Unknown")`

### 3. Summary
Contains country-wise headline statistics.

Formulas used:

- COUNTIF: `=COUNTIF(Records!$C:$C,A2)`
- AVERAGEIF: `=AVERAGEIF(Records!$C:$C,A2,Records!$E:$E)`
- SUMIF: `=SUMIF(Records!$C:$C,A2,Records!$E:$E)`
- AVERAGE: `=AVERAGE(ViewValues)`
- SUM: `=SUM(ViewValues)`

The named range `ViewValues` refers to the views column in the Records sheet.

### 4. Pivot_Summary
Contains a Pandas-generated pivot-style summary of average views by category and country.

Rows: Category name  
Columns: Country  
Values: Average views

Note: This is a generated pivot-style summary, not an interactive native Excel PivotTable.

## Cross-Checking SQL and Excel

The SQL database and Excel source data were compared.

| Metric | SQL | Excel | Status |
|---|---:|---:|---|
| GB records | 15,000 | 15,000 | Match |
| Overall records | 46,000 | 46,000 | Match |
| Overall total views | 54,264,601,254 | 54,264,601,254 | Match |

All checked values matched.

## Tools and Technologies

- Python
- SQLite
- Pandas
- OpenPyXL
- Google Colab
- Excel-compatible XLSX workbook

## Conclusion

The TrendPulse Part 4 analysis successfully created a relational
SQLite database, executed eight SQL queries, and generated an
Excel workbook with summary formulas, filtering, conditional
formatting, a named range, and a pivot-style analysis.

SQL and Excel results were cross-checked successfully.
