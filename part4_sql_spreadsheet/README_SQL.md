# TrendPulse - Part 4 SQL Analysis

## Database
Database name: trendpulse_db

## Tables
1. categories - Category information.
2. videos - One row per unique video.
3. trending_records - Video trending records by country and date.

## Relationships
- categories.category_id -> videos.category_id
- videos.video_id -> trending_records.video_id

## Primary Keys
- categories: category_id
- videos: video_id
- trending_records: record_id

## Foreign Keys
- videos.category_id references categories.category_id
- trending_records.video_id references videos.video_id

## SQL Queries
The SQL script contains nine queries covering:
- WHERE
- ORDER BY
- LIMIT
- DISTINCT
- Column aliases
- GROUP BY and HAVING
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN

## Import Instructions
1. Open MySQL Workbench.
2. Connect to your MySQL server.
3. Open trendpulse.sql.
4. Execute the database and table creation statements.
5. Import categories.csv, videos.csv and trending_records.csv using Table Data Import Wizard.
6. Execute the analysis queries.
7. Record the row counts and query outputs.

## Join Justifications
- INNER JOIN: Shows videos that have matching category information.
- LEFT JOIN: Keeps all videos, including those without trending records.
- RIGHT JOIN: Keeps all categories, including categories without matching videos.
