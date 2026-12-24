# Part 1 - Python Foundations

## Project Name
TrendPulse - What's Actually Trending Right Now

## Project Description
This project analyses a synthetic dataset containing video trending
statistics from the US, GB, and IN countries.

The objective is to practise Python programming fundamentals and
analyse video information using core Python data structures.

All findings describe this synthetic dataset and not actual YouTube trends.

## Dataset Information
- US videos: 16,080 records
- GB videos: 15,075 records
- IN videos: 15,075 records
- Total records: 46,230
- Category dictionary: 17 categories

## Data Cleaning
The project performs:
- Numeric conversion
- Boolean conversion
- Date conversion
- Category name mapping
- Invalid value handling
- Data cleaning summary

## Python Concepts Covered
1. Variables and configuration
2. Functions
3. Lists of dictionaries
4. Tuples
5. Sets and set operations
6. Dictionary counting
7. Nested dictionaries
8. Variable scope
9. String and title analysis
10. For loops and range()
11. While loops, break, and continue
12. Conditional statements
13. Nested if conditions
14. Code refactoring

## Video Classification
Videos are classified into:
- Viral Hit
- Steady Performer
- Divisive
- Low Engagement
- Unrated

## Classification Results
| Classification | Count |
|---|---:|
| Low Engagement | 8722 |
| Steady Performer | 27416 |
| Viral Hit | 9497 |
| Divisive | 51 |
| Unrated | 544 |
| Total | 46230 |

## Tools Used
- Python
- Google Colab
- Pandas (CSV reading and record conversion)
- NumPy (imported for the project environment)

## Project Structure
```text
part1_python_foundations/
    README.md
    data/
        USvideos.csv
        GBvideos.csv
        INvideos.csv
        categories.csv
```

## Important Note
The dataset is synthetic. Results must not be interpreted as
real-world YouTube statistics.