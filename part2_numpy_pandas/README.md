# Part 2 — NumPy and Pandas

## Project: TrendPulse — What's Actually Trending Right Now

This part explores synthetic trending-video data from the US, GB, and IN.

## Contents
- TrendPulse_Part2.ipynb
- data/ — Four CSV dataset files
- requirements.txt

## Concepts Covered

### NumPy
- Arrays, shape and data types
- Indexing and slicing
- Vectorized calculations
- Like ratio and comment rate
- Min-max normalization
- Engagement scoring
- Log transformation
- Boolean masks
- Reshaping and broadcasting

### Pandas
- Data loading and inspection
- Date conversion and data types
- Missing-value handling
- Duplicate detection and removal
- Category merging
- Filtering with boolean conditions
- loc, iloc and sorting
- GroupBy and aggregation
- Value counts and percentages
- Trending duration analysis
- Video and channel summaries
- Concatenation and merging

## Engagement Score

The engagement score uses these weights:
- Like ratio: 40%
- Normalized likes: 30%
- Normalized comments: 20%
- Normalized views: 10%

The weights prioritize positive audience response while also considering
interaction volume and reach.

## Data Quality Decisions

- Missing likes and comment counts were filled with zero.
- Missing descriptions were replaced with empty strings.
- Exact duplicate rows were removed.
- The category table was joined using a left merge.
- Negative days-to-trend values were retained and identified as
  date anomalies.
- Missing country-date combinations in the daily array were
  represented as zero; these may indicate differences in dataset coverage.

## Dataset

The data is synthetic and intended for educational analysis.
It does not represent actual YouTube performance.

## Installation

Install the required packages:

    pip install -r requirements.txt

## Running

Open TrendPulse_Part2.ipynb in Google Colab or Jupyter Notebook
and run the cells from top to bottom.

AI tools were used for learning support, debugging, and documentation.
