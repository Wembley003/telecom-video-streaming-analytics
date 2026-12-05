-- Telecom Video Streaming Consumption Analytics (SQL Portfolio)
-- Schema: consumos_video(DATE, CUSTOMER_ID, REGION, DEVICE, TITLE, GENRE, SCREENTIME, LENGTH, VIDEO_FORMAT, AUDIO_LANGUAGE, SEGMENTO)

-- 1. Active Unique Customers, Total Events & Watch Hours
SELECT
    COUNT(DISTINCT CUSTOMER_ID)                 AS unique_customers,
    COUNT(*)                                    AS total_events,
    ROUND(SUM(SCREENTIME) / 3600.0, 2)          AS total_hours,
    ROUND(COUNT(*) * 1.0 / COUNT(DISTINCT CUSTOMER_ID), 2) AS avg_events_per_customer
FROM consumos_video;

-- 2. Top Genres by Watch Hours & Share (%)
SELECT
    GENRE,
    COUNT(*)                                    AS total_events,
    ROUND(SUM(SCREENTIME) / 3600.0, 2)          AS hours_watched,
    ROUND(100.0 * SUM(SCREENTIME) / SUM(SUM(SCREENTIME)) OVER (), 2) AS share_pct
FROM consumos_video
GROUP BY GENRE
ORDER BY hours_watched DESC;

-- 3. Multi-Device Usage Analysis
WITH per_customer AS (
    SELECT CUSTOMER_ID, COUNT(DISTINCT DEVICE) AS num_devices
    FROM consumos_video
    GROUP BY CUSTOMER_ID
)
SELECT
    CASE WHEN num_devices > 1 THEN 'Multi-Device' ELSE 'Single-Device' END AS device_profile,
    COUNT(*) AS customers,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_customers
FROM per_customer
GROUP BY 1;

-- 4. Regional Genre Affinity (Top Genre per Region via Window Function)
WITH region_genre AS (
    SELECT
        REGION,
        GENRE,
        ROUND(SUM(SCREENTIME) / 3600.0, 2) AS hours_watched,
        ROW_NUMBER() OVER (PARTITION BY REGION ORDER BY SUM(SCREENTIME) DESC) AS rn
    FROM consumos_video
    GROUP BY REGION, GENRE
)
SELECT REGION, GENRE AS top_genre, hours_watched
FROM region_genre
WHERE rn = 1
ORDER BY hours_watched DESC;

-- 5. Daily Consumption Trend (Weekend vs Weekday Seasonality)
SELECT
    DATE,
    COUNT(*)                           AS events,
    COUNT(DISTINCT CUSTOMER_ID)        AS active_customers,
    ROUND(SUM(SCREENTIME) / 3600.0, 2) AS hours_watched
FROM consumos_video
GROUP BY DATE
ORDER BY DATE;

-- 6. Top 10 Most Watched Titles
SELECT
    TITLE,
    GENRE,
    COUNT(*)                           AS events,
    ROUND(SUM(SCREENTIME) / 3600.0, 2) AS hours_watched,
    ROUND(AVG(CASE WHEN LENGTH > 0 THEN LEAST(SCREENTIME * 1.0 / LENGTH, 1.0) END) * 100, 1) AS avg_completion_pct
FROM consumos_video
GROUP BY TITLE, GENRE
ORDER BY hours_watched DESC
LIMIT 10;

-- 7. Customer Recurrence Segmentation (Active Days per Month)
WITH active_days AS (
    SELECT CUSTOMER_ID, COUNT(DISTINCT DATE) AS days_active
    FROM consumos_video
    GROUP BY CUSTOMER_ID
)
SELECT
    CASE
        WHEN days_active = 1 THEN '1 Day (Light User)'
        WHEN days_active BETWEEN 2 AND 3 THEN '2-3 Days (Medium Frequency)'
        ELSE '4+ Days (Heavy User)'
    END AS recurrence_tier,
    COUNT(*) AS customers,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_customers
FROM active_days
GROUP BY 1
ORDER BY customers DESC;
