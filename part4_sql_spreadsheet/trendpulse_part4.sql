
-- TrendPulse Part 4: SQLite Database Schema
-- Database file: trendpulse.db

PRAGMA foreign_keys = ON;

-- TABLE 1: Categories
CREATE TABLE IF NOT EXISTS categories (
    category_id INTEGER PRIMARY KEY,
    category_name TEXT NOT NULL
);

-- TABLE 2: Videos
CREATE TABLE IF NOT EXISTS videos (
    video_id TEXT PRIMARY KEY,
    title TEXT,
    channel_title TEXT,
    category_id INTEGER,
    publish_time TEXT,
    FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);

-- TABLE 3: Trending Records
CREATE TABLE IF NOT EXISTS trending_records (
    record_id INTEGER PRIMARY KEY,
    video_id TEXT NOT NULL,
    country TEXT NOT NULL,
    trending_date TEXT NOT NULL,
    views INTEGER DEFAULT 0,
    likes INTEGER DEFAULT 0,
    dislikes INTEGER DEFAULT 0,
    comment_count INTEGER DEFAULT 0,
    FOREIGN KEY (video_id)
        REFERENCES videos(video_id),
    UNIQUE (video_id, country, trending_date)
);

-- ROW COUNT CHECK
SELECT COUNT(*) AS total_categories FROM categories;
SELECT COUNT(*) AS total_videos FROM videos;
SELECT COUNT(*) AS total_trending_records FROM trending_records;

-- QUERY 1: DISTINCT COUNTRIES
SELECT DISTINCT country
FROM trending_records;

-- QUERY 2: TOP 10 MOST VIEWED RECORDS
SELECT video_id, country, views AS total_views
FROM trending_records
ORDER BY views DESC
LIMIT 10;

-- QUERY 3: RECORDS ABOVE 1 MILLION VIEWS
SELECT video_id, country, views, likes
FROM trending_records
WHERE views > 1000000
ORDER BY views DESC
LIMIT 10;

-- QUERY 4: COUNTRY-WISE SUMMARY
SELECT
    country,
    COUNT(*) AS total_records,
    AVG(views) AS average_views,
    SUM(views) AS total_views
FROM trending_records
GROUP BY country
ORDER BY average_views DESC;

-- QUERY 5: HAVING FILTER
SELECT
    country,
    AVG(views) AS average_views
FROM trending_records
GROUP BY country
HAVING AVG(views) > 1000000
ORDER BY average_views DESC;

-- QUERY 6: INNER JOIN
SELECT
    t.video_id,
    v.title,
    c.category_name,
    t.country,
    t.views
FROM trending_records AS t
INNER JOIN videos AS v
    ON t.video_id = v.video_id
LEFT JOIN categories AS c
    ON v.category_id = c.category_id
ORDER BY t.views DESC
LIMIT 10;

-- QUERY 7: LEFT JOIN
SELECT
    v.video_id,
    v.title,
    v.category_id,
    c.category_name
FROM videos AS v
LEFT JOIN categories AS c
    ON v.category_id = c.category_id
LIMIT 10;

-- QUERY 8: RIGHT JOIN
SELECT
    c.category_id,
    c.category_name,
    v.video_id,
    v.title
FROM videos AS v
RIGHT JOIN categories AS c
    ON v.category_id = c.category_id
ORDER BY c.category_id;
