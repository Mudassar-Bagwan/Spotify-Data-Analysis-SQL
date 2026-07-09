-- open sql in cmd with this command (client side)
-- mysql --local-infile=1 -u root -p
-- SET GLOBAL local_infile = 1; (server side) 

-- creating a database 
CREATE DATABASE spotify_db;
USE spotify_db;

-- creating a table to import data in it  

CREATE TABLE IF NOT EXISTS spotify(
Artist	varchar(255),
Track varchar(255),
Album	varchar(255),
Album_type	varchar(50),
Danceability	FLOAT,
Energy	FLOAT,
Loudness	FLOAT,
Speechiness	FLOAT,
Acousticness	FLOAT,
Instrumentalness	FLOAT,
Liveness	FLOAT,
Valence	FLOAT,
Tempo	FLOAT,
Duration_min	FLOAT,
Title	varchar(255),
Channel	varchar(255),
Views	BIGINT,
Likes	BIGINT,
Comments	BIGINT,
Licensed	BOOLEAN,
official_video	BOOLEAN,
Stream	BIGINT,
EnergyLiveness	FLOAT,
most_playedon	VARCHAR(55)
);
-- while importing the values for these col were True, False & mysql was treating them as String & since datatype was boolean it was throughing error:

ALTER TABLE spotify MODIFY Licensed char(10);
ALTER TABLE spotify MODIFY Official_video char(10);

-- checking the table fields:

SELECT * FROM spotify;
SHOW COLUMNS FROM spotify;
-- Get number of columns : 24 
SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'spotify_db'
  AND TABLE_NAME = 'spotify';

-- Get number of rows: 0 because we havent import data from our csv file yet 
SELECT COUNT(*) AS total_rows
FROM spotify;

-- Importing data from csv file:
-- I have used CLI for importing file with this command:
LOAD DATA LOCAL INFILE 'D:\MY_SQL\spotify\cleaned_dataset.csv'
INTO TABLE spotify
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- SET GLOBAL local_infile = 0;
-- SHOW VARIABLES LIKE 'local_infile';
 -- SHOW GLOBAL VARIABLES LIKE 'local_infile'; 
 SHOW VARIABLES like "secure_file_priv";

Get number of columns : 24 
SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'spotify_db'
  AND TABLE_NAME = 'spotify';
  
-- Get number of rows: 20594 correct just skipped 1 row of header.  

SELECT COUNT(*) AS total_rows
FROM spotify;
-- So the shape of our dataset is 24 X 20594 

-- EDA 

SELECT * FROM spotify LIMIT 10;
SELECT COUNT(DISTINCT artist) FROM spotify; -- 2074 across 20k rows it means 1 artist has multiple Track & album
SELECT COUNT(DISTINCT track) FROM spotify; -- 17524 across 20k rows it means track names are repeated but their artist or album are different
										   -- different artist can make songs with same names.
SELECT COUNT(DISTINCT album) FROM spotify; -- 11790 
SELECT COUNT(DISTINCT album_type) FROM spotify; -- 4types
SELECT DISTINCT album_type FROM spotify; -- album, single, compilation, 0.396: anomaly
SELECT * FROM spotify WHERE album_type = 0.396; -- it's the same record where there is a null value & duration is 0 it can't be 0 we need to delete this
SET SQL_SAFE_UPDATES = 0; -- turning off so i can delete this row
DELETE FROM spotify WHERE duration_min =0 AND most_playedon IS NULL ; -- now only 3 album_types !!
SET SQL_SAFE_UPDATES =1; -- again turn it on to protect accidental change 

-- checking for NULL/blank values: all set no null values
SELECT
SUM(	Artist	IS NULL) AS	missing_artist,
SUM(	Track	IS NULL) AS	missing_track,
SUM(	Album	IS NULL) AS	missing_album,
SUM(	Album_type	IS NULL) AS	missing_albumtype,
SUM(	Danceability	IS NULL) AS	missing_danceability,
SUM(	Energy	IS NULL) AS	missing_energy,
SUM(	Loudness	IS NULL) AS	missing_loudness,
SUM(	Speechiness	IS NULL) AS	missing_speechiness,
SUM(	Acousticness	IS NULL) AS	missing_acousticness,
SUM(	Instrumentalness	IS NULL) AS	missing_instrumentalness,
SUM(	Liveness	IS NULL) AS	missing_liveness,
SUM(	Valence	IS NULL) AS	missing_valence,
SUM(	Tempo	IS NULL) AS	missing_tempo,
SUM(	Duration_min	IS NULL) AS	missing_duration_min,
SUM(	Title	IS NULL) AS	missing_title,
SUM(	Channel	IS NULL) AS	missing_channel,
SUM(	Views	IS NULL) AS	missing_views,
SUM(	Likes	IS NULL) AS	missing_likes,
SUM(	Comments	IS NULL) AS	missing_comments,
SUM(	Licensed	IS NULL) AS	missing_licensed,
SUM(	official_video	IS NULL) AS	missing_official_video,
SUM(	Stream	IS NULL) AS	missing_stream,
SUM(	EnergyLiveness	IS NULL) AS	missing_energyliveness,
SUM(	most_playedon	IS NULL) AS	missing_playedon
FROM spotify;

-- here in excel in this col there were blank values but sql converted it into 0 while importing & the data in this is numeric so 
-- it's perfectly fine!! 

SELECT EnergyLiveness
FROM spotify
WHERE EnergyLiveness = 0
LIMIT 20;

