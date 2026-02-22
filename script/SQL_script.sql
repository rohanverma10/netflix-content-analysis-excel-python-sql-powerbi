USE netflix;

SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'local_infile';

DROP TABLE IF EXISTS netflix;

CREATE TABLE netflix (
    show_id VARCHAR(10),
    type VARCHAR(20),
    title TEXT,
    director TEXT,
    country TEXT,
    date_added DATE,
    month_added INT,
    year_added INT,
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(20),
    listed_in TEXT,
    movie_duration_min INT NULL,
    tv_seasons INT NULL,
    content_age INT NULL
);

SHOW TABLES;

LOAD DATA LOCAL INFILE "C:/Users/ROHAN/Desktop/Project/Netflix/dataset/netflix.csv"
INTO TABLE netflix
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM netflix;
SELECT * FROM netflix;

# Is Netflix more focused on Movies or TV Shows?
SELECT type,
       COUNT(*) AS total_titles,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM netflix), 2) AS percentage_share
FROM netflix
GROUP BY type;

# How has Netflix expanded its content library over time?
SELECT YEAR(date_added) AS added_year,
       COUNT(*) AS titles_added
FROM netflix
WHERE date_added IS NOT NULL
GROUP BY YEAR(date_added)
ORDER BY added_year;

# Is there a strategic shift toward TV Shows over time?
SELECT YEAR(date_added) AS added_year,
       type,
       COUNT(*) AS titles_added
FROM netflix
WHERE date_added IS NOT NULL
GROUP BY YEAR(date_added), type
ORDER BY added_year, type;

# Is content geographically concentrated?
SELECT country,
       COUNT(*) AS total_titles
FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

# Are certain genres dominating the catalog?
SELECT listed_in,
       COUNT(*) AS total_titles
FROM netflix
GROUP BY listed_in
ORDER BY total_titles DESC
LIMIT 10;

# Is Netflix dependent on a few directors?
SELECT director,
       COUNT(*) AS total_titles
FROM netflix
WHERE director IS NOT NULL
GROUP BY director
ORDER BY total_titles DESC
LIMIT 10;

# Are shorter movies dominating?
SELECT AVG(movie_duration_min) AS avg_movie_duration
FROM netflix
WHERE type = 'Movie';

# What % of movies are under 120 minutes?
SELECT 
    CASE 
        WHEN movie_duration_min <= 90 THEN '0-90 min'
        WHEN movie_duration_min <= 120 THEN '91-120 min'
        ELSE '120+ min'
    END AS duration_group,
    COUNT(*) AS total_movies
FROM netflix
WHERE type = 'Movie'
GROUP BY duration_group;

# Are most TV shows single-season?
SELECT 
    CASE 
        WHEN tv_seasons = 1 THEN '1 Season'
        WHEN tv_seasons <= 3 THEN '2-3 Seasons'
        ELSE '4+ Seasons'
    END AS season_group,
    COUNT(*) AS total_shows
FROM netflix
WHERE type = 'TV Show'
GROUP BY season_group;

# Is Netflix focused more on adults or family audiences?
SELECT rating,
       COUNT(*) AS total_titles
FROM netflix
GROUP BY rating
ORDER BY total_titles DESC;

# What proportion of Netflix content is adult-oriented?
SELECT 
    ROUND(
        SUM(CASE WHEN rating IN ('R','NC-17','TV-MA') THEN 1 ELSE 0 END) 
        * 100.0 / COUNT(*), 2
    ) AS adult_percentage
FROM netflix;

# Is Netflix focusing on recent releases?
SELECT 
    AVG(release_year - year_added) AS avg_content_age
FROM netflix
WHERE date_added IS NOT NULL;

# How deep is Netflix’s classic content library?
SELECT title, release_year
FROM netflix
ORDER BY release_year ASC
LIMIT 10;

# Are Movies more adult-focused than TV Shows?
SELECT type,
       rating,
       COUNT(*) AS total_titles
FROM netflix
GROUP BY type, rating
ORDER BY type, total_titles DESC;

# Which content type is growing faster?
SELECT year_added,
       type,
       COUNT(*) AS titles_added
FROM netflix
WHERE year_added IS NOT NULL
GROUP BY year_added, type
ORDER BY year_added;