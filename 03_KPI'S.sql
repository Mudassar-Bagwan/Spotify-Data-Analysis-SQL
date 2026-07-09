-- Streaming KPIs

-- Total Streams
SELECT FORMAT(SUM(stream),0) 
FROM spotify;


-- Average Streams per Track

SELECT AVG(stream)
FROM spotify;

-- Tracks Above 1B Streams
SELECT COUNT(DISTINCT track)
FROM spotify
WHERE stream > 1000000000;

-- Engagement KPIs
-- Total Views
SELECT SUM(views)
FROM spotify;

-- Total Likes
SELECT SUM(likes)
FROM spotify;

-- Total Comments
SELECT SUM(comments)
FROM spotify;

-- Audio Feature KPIs
-- Average Danceability

SELECT AVG(danceability)
FROM spotify;

-- Average Energy
SELECT AVG(energy)
FROM spotify;

-- Average Liveness
SELECT AVG(liveness)
FROM spotify;

-- Platform KPIs
-- Spotify vs YouTube Share

SELECT
most_playedon,
COUNT(*) tracks,
ROUND(
COUNT(*)*100/
SUM(COUNT(*)) OVER(),
2
) percentage
FROM spotify
GROUP BY most_playedon; 
