# TrendPulse — Part 3
## Visualization, EDA & Business Thinking

### Project Overview
This project explores synthetic YouTube Trending Video Statistics
for the US, GB and IN datasets.

### Tools Used
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Plotly

### Data Cleaning
- Combined three country datasets.
- Removed 230 duplicate records.
- Removed 92 unavailable video records.
- Filled missing likes and comments with 0.
- Filled missing descriptions with empty strings.
- Merged category names.
- Final dataset: 45,908 rows and 18 columns.

### Visualizations
Five Matplotlib charts:
1. Trending records by category.
2. Log-scaled views distribution.
3. Views versus likes.
4. Average views over trending dates.
5. Views distribution by category.

Two interactive Plotly charts:
1. Views versus likes by category.
2. Average views by category.

### Statistical Analysis
Views:
- Mean: 1,180,231.96
- Median: 318,570
- Mode: 16,000
- Skewness: 27.94
- Outliers: 5,073

Likes:
- Mean: 45,861.45
- Median: 10,205.5
- Mode: 0
- Skewness: 44.49
- Outliers: 5,255

Potential outliers were retained because they may represent genuine
high-performing videos.

### Correlation Analysis
- Views and likes: 0.9209
- Views and comments: 0.9155

Correlation does not establish causation.

### Video Performance Funnel

| Stage | Count | Conversion |
|---|---:|---:|
| All trending videos | 14,688 | 100% |
| Above median peak views | 7,344 | 50% |
| Above 90th percentile | 1,469 | 10% |
| Videos with 1000+ comments | 9,132 | 62.17% |

The funnel stages are independent thresholds.

### Retention Analysis

| Day | Retention |
|---|---:|
| Day 2 | 63.15% |
| Day 3 | 41.98% |
| Day 5 | 19.49% |
| Day 7 | 10.03% |

GB showed the highest day-7 retention (15.31%), followed by US
(11.62%) and IN (6.09%).

Videos without sufficient observation time were excluded from
each retention denominator.

### Cohort Analysis
Twelve weekly cohorts were compared using average peak views
and average trending lifespan.

The 2018-01-01 to 2018-01-07 cohort had the highest average
peak views, approximately 1.27 million. The final cohort was
smaller, so its results should be interpreted cautiously.

### Content Strategy Briefing
Entertainment leads with 12,244 trending records (26.67%).
Music has the highest average views at approximately 3.19 million.
Videos take an average of 5.09 days from publishing to trending.
Only 10.03% of eligible videos remain trending on day 7.
GB has the strongest day-7 retention among the three countries.
Views have strong positive relationships with likes and comments.
Weekly cohorts show differences in views and trending lifespan.
These findings use synthetic data and a fixed observation window
and should not be generalized to real YouTube.

### How to Run
1. Install dependencies using:
   pip install -r requirements.txt
2. Open TrendPulse_Part3.ipynb in Google Colab.
3. Upload the original dataset ZIP when prompted.
4. Run notebook cells from top to bottom.

### Limitation
This project uses synthetic data and a fixed observation period.
Its results are not representative of actual YouTube performance.
