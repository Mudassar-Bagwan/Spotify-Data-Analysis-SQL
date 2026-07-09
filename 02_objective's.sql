SELECT * FROM spotify;

-- Objective 1
-- Identify tracks that achieved more than 1 billion streams to determine highly successful songs.

SELECT track FROM spotify WHERE stream > 1000000000; -- total 385 tracks
SELECT COUNT(DISTINCT track) FROM spotify WHERE Stream > 1000000000; -- distinct 316 tracks 

-- Objective 2
-- Analyze the relationship between albums and contributing artists.

SELECT Album, Artist FROM spotify ORDER BY 1;
SELECT DISTINCT Album, Artist FROM spotify ORDER BY 1;
SELECT artist, COUNT(album) AS album_per FROM spotify GROUP BY Artist; -- 1 artist can have or contribute to multiple albums
SELECT Album, COUNT(Artist) FROM spotify GROUP BY Album; -- in 1 album more than 1 artist can contribute

-- Objective 3
-- Measure total audience engagement (comments) for licensed content.

SELECT track, SUM(comments) FROM spotify WHERE Licensed = "True" GROUP BY track;
SELECT SUM(comments) FROM spotify WHERE Licensed = "True"; -- total 49,70,10,680 licensed tracks


-- Objective 4
-- Identify tracks released under the Single album category.
SELECT Track, Album_type FROM spotify WHERE Album_type = 'single';
SELECT album_type, COUNT(track) as total_track FROM spotify WHERE Album_type LIKE 'single' GROUP BY Album_type; -- total 4973
SELECT track, COUNT(album_type) FROM spotify WHERE Album_type = 'single' GROUP BY Track;

-- Objective 5
-- Evaluate artist productivity by calculating total tracks produced per artist.

SELECT artist, COUNT(track) FROM spotify GROUP BY Artist;

----------------------------------------------------------------------------------------------------------------------------------------------
SELECT * from spotify;

-- Objective 6
-- Determine the average danceability score for each album to understand listening behavior.

SELECT album, AVG(danceability) AS average_danceability FROM spotify GROUP BY Album; 

-- Objective 7
-- Identify the top energy-driven tracks based on energy score.

SELECT track, MAX(energy) FROM spotify GROUP BY Track ORDER BY 2 DESC LIMIT 5;

-- Objective 8
-- Analyze views and likes performance for official video releases.

SELECT track, views, likes FROM spotify WHERE Official_video = 'TRUE';
SELECT track, SUM(views), SUM(likes) FROM spotify WHERE Official_video = 'TRUE' GROUP BY Track;
SELECT COUNT(track) FROM spotify WHERE Official_video LIKE "TRUE"; -- total 15634 

-- Objective 9
-- Measure album popularity through total accumulated views.

SELECT DISTINCT Album, SUM(views), count(Track) FROM spotify GROUP BY Album ORDER BY 1;
SELECT album, track,Views, COUNT(track) FROM spotify GROUP BY Album, Track, views ORDER BY 1, 2 ;

-- Objective 10
-- Compare platform dominance by identifying tracks streamed more on Spotify than YouTube.

SELECT * FROM spotify;
SELECT track, stream, most_playedon FROM spotify;

SELECT * FROM
(SELECT track,
		coalesce(SUM(CASE WHEN most_playedon = "Youtube" THEN stream END),0) AS streamed_on_youtube,
		coalesce(SUM(CASE WHEN most_playedon = "Spotify" THEN stream END),0) AS streamed_on_spotify
FROM spotify
GROUP BY Track
) as t1 
WHERE streamed_on_spotify > streamed_on_youtube 
AND streamed_on_youtube != 0;

----------------			----------------		--------------------------------------------------------------------------------------
SELECT * FROM spotify;
-- Objective 11
-- Determine the top 3 most viewed tracks for each artist using ranking analysis.

SELECT artist, track, views,top_3 FROM 
(SELECT artist, track, views, DENSE_RANK() OVER(PARTITION BY artist ORDER BY views DESC) as top_3 FROM spotify) t1 
WHERE top_3 <= 3
;

-- Objective 12
-- Identify tracks whose liveness exceeds the overall dataset average.

SELECT * FROM spotify;
SELECT track, artist, liveness FROM spotify  WHERE  liveness >
(SELECT AVG(liveness) avg_liveness FROM spotify) 
;

-- Objective 13
-- Measure the difference between maximum and minimum energy levels across albums.

WITH cte AS
(
SELECT album,
	MAX(energy) AS highest_energy,
	MIN(energy) AS lowest_energy
FROM spotify
GROUP BY album
) 
SELECT album,
		highest_energy - lowest_energy AS diff_energy 
FROM cte 
ORDER BY 2 DESC;

-- Objective 14
-- Evaluate musical intensity by calculating the Energy-to-Liveness ratio.

SELECT track, 
	energy/liveness AS energy_to_liveness_ratio
FROM spotify
WHERE 
liveness > 0 AND
energy / liveness > 1.2
;

-- Objective 15
-- Analyze audience engagement growth using cumulative likes ordered by views.

SELECT 
	track, views, likes,
    SUM(likes) OVER(ORDER BY views) AS cumulative_sum_likes
FROM spotify
WHERE views > 0 AND likes > 0
;

