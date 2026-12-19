# TrendPulse — Part 2: NumPy and Pandas

## Project Overview
This part of TrendPulse focuses on using NumPy and Pandas to clean, transform, analyze, and summarize synthetic YouTube trending video data from the US, GB, and IN datasets.

## Files Included
- `TrendPulse_Part2.ipynb` — Complete analysis notebook.
- `data/USvideos.csv` — US video dataset.
- `data/GBvideos.csv` — GB video dataset.
- `data/INvideos.csv` — India video dataset.
- `data/categories.csv` — Video category lookup.
- `requirements.txt` — Required Python libraries.

## Topics Covered
- NumPy arrays, indexing, and slicing.
- Vectorized calculations and broadcasting.
- Engagement score calculation and normalization.
- Pandas DataFrames and data inspection.
- Date conversion and data cleaning.
- Missing-value handling and duplicate removal.
- Filtering, sorting, and indexing.
- Merging and concatenating datasets.
- GroupBy aggregation and trend analysis.
- Video trending duration and channel summaries.

## Engagement Score
The engagement score uses the following weights:

- Like ratio: 40%
- Normalized likes: 30%
- Normalized comments: 20%
- Normalized views: 10%

The weights prioritize audience approval while also considering interaction volume and reach.

## Data Cleaning Decisions
- Missing likes and comment counts were replaced with zero.
- Missing descriptions were replaced with empty strings.
- 230 exact duplicate rows were removed.
- Category information was joined using a left merge to preserve all video records.
- Negative `days_to_trend` values were retained and treated as date anomalies.
- Missing country-date combinations were zero-filled for the daily comparison, with dataset coverage limitations acknowledged.

## Installation
Install the required libraries:

```bash
pip install -r requirements.txt
```

## How to Run
1. Open `TrendPulse_Part2.ipynb` in Google Colab or Jupyter Notebook.
2. Ensure the four CSV files are available in the `data/` folder.
3. Run the notebook cells from top to bottom.

## Final Validation
- Combined cleaned dataset: 46,000 rows and 21 columns.
- Unique video-country records: 15,059.
- Categories: 14.
- Countries: US, GB, IN.
- Missing values: 0.
- Duplicate rows: 0.
- Engagement score: Available for all records.

## Dataset Note
The datasets are synthetic and are used for educational data-analysis practice. They should not be interpreted as actual YouTube platform statistics. and documentation.
