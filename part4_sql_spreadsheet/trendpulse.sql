
CREATE DATABASE IF NOT EXISTS trendpulse_db;
USE trendpulse_db;

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE videos (
    video_id VARCHAR(20) PRIMARY KEY,
    title TEXT,
    channel_title VARCHAR(255),
    category_id INT,
    publish_time DATETIME,
    tags TEXT,
    thumbnail_link TEXT,
    description LONGTEXT,
    FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);

CREATE TABLE trending_records (
    record_id INT PRIMARY KEY,
    video_id VARCHAR(20) NOT NULL,
    country CHAR(2) NOT NULL,
    trending_date DATE NOT NULL,
    views BIGINT,
    likes BIGINT,
    dislikes BIGINT,
    comment_count BIGINT,
    FOREIGN KEY (video_id)
        REFERENCES videos(video_id)
);



-- =========================================
-- TRENDPULSE PART 4: SQL ANALYSIS QUERIES
-- =========================================

USE trendpulse_db;

-- 1. WHERE: Videos with more than 1 million views
SELECT video_id, views
FROM trending_records
WHERE views > 1000000;

-- 2. ORDER BY: Top videos by views
SELECT video_id, views
FROM trending_records
ORDER BY views DESC;

-- 3. LIMIT: Top 10 viewed records
SELECT video_id, country, views
FROM trending_records
ORDER BY views DESC
LIMIT 10;

-- 4. DISTINCT: Countries in the dataset
SELECT DISTINCT country
FROM trending_records;

-- 5. Column aliases: Average views by country
SELECT country,
       AVG(views) AS average_views
FROM trending_records
GROUP BY country;

-- 6. GROUP BY and HAVING: Categories with more than 100 videos
SELECT v.category_id,
       COUNT(*) AS video_count
FROM videos v
GROUP BY v.category_id
HAVING COUNT(*) > 100;

-- 7. INNER JOIN: Video records with category names
SELECT v.video_id,
       v.title,
       c.category_name
FROM videos v
INNER JOIN categories c
ON v.category_id = c.category_id;

-- 8. LEFT JOIN: All videos and their trending records
SELECT v.video_id,
       v.title,
       t.country,
       t.views
FROM videos v
LEFT JOIN trending_records t
ON v.video_id = t.video_id;

-- 9. RIGHT JOIN: All categories and matching videos
SELECT c.category_id,
       c.category_name,
       v.video_id
FROM videos v
RIGHT JOIN categories c
ON v.category_id = c.category_id;

