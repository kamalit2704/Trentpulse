
# TrendPulse - Part 3: Visualization and EDA

## Project Overview

TrendPulse is a data analysis project that explores video
trending patterns across the United States, Great Britain,
and India using synthetic video data.

Part 3 focuses on data visualization and Exploratory Data
Analysis (EDA).

## Objectives

- Analyze video views across different countries.
- Compare average views across video categories.
- Explore the relationship between views, likes, dislikes,
  and comments.
- Identify the top trending videos.
- Create visualizations using Matplotlib, Seaborn, and Plotly.
- Export analysis results and create a final EDA report.

## Dataset

The project uses synthetic video datasets for three countries:

- USvideos.csv
- GBvideos.csv
- INvideos.csv
- categories.csv

Total combined records: 46,230

## Tools and Libraries

- Python
- NumPy
- Pandas
- Matplotlib
- Seaborn
- Plotly
- Google Colab

## Project Structure

```text
part3_visualization_eda/
    data/
    output/
        charts/
        tables/
    reports/
    README.md
    requirements.txt
    Part3_Visualization_EDA.ipynb
```

## Key Findings

- Great Britain has the highest average video views.
- Category 10 has the highest average views.
- Lena Ortiz - Monsoon (Live) is the top video by views.
- Likes have a strong positive correlation with views.
- Great Britain has the highest average engagement.

## Visualizations

The project includes country-wise, category-wise,
distribution, correlation, and top-video visualizations.

Interactive charts are saved as HTML files.
Static charts are saved as PNG files.

## Final Report

The final EDA summary is available in:

reports/final_eda_summary.txt

## How to Run

1. Open Part3_Visualization_EDA.ipynb in Google Colab.
2. Make sure the required libraries are installed.
3. Run the notebook cells from beginning to end.

## Note

This project uses synthetic data for educational purposes.
