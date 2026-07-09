# 🎧 Spotify Data Analysis Using SQL

*A SQL project analyzing over 20,000 songs to understand what makes music successful — from streaming numbers to platform behavior — all using MySQL.*

---

## 📌 The Business Problem

Streaming platforms like Spotify and YouTube sit on mountains of data about every song ever played — how danceable it is, how many people streamed it, which platform people prefer to listen on, and much more. But raw data sitting in a spreadsheet or database tells you nothing on its own.

The question I set out to answer with this project was:

> **"What patterns separate a hit song from an average one, and how do artists, albums, and platforms compare against each other?"**

To explore this, I worked with a real dataset of **20,594 songs**, covering **2,074 artists** and **11,790 albums**, and used **MySQL** to clean, organize, and query it — the same way a data analyst would in a real streaming or media company.

---

## 🧹 Step 1: Setting Up the Database & Cleaning the Data

Before any analysis, the data had to be loaded into a proper database and checked for problems — this is the unglamorous but essential part of every real analytics project.

**What I did:**
- Designed a **database schema** (`spotify_db`) with a table holding 24 different attributes per song — things like danceability, energy, views, likes, streams, and which platform (Spotify or YouTube) each song was mostly played on
- Imported the raw CSV data directly into MySQL
- **Fixed a data-type mismatch**: some columns (like "Licensed" and "Official Video") were supposed to be True/False, but MySQL was rejecting them — I corrected the column types so the import worked cleanly
- **Found and removed a bad row**: one record had impossible values (a duration of 0 minutes and a broken album type) — I identified and deleted it so it wouldn't distort the analysis
- **Checked every single column for missing data** — the good news: the dataset was clean, with no missing values anywhere

**End result:** a clean, reliable table of **20,593 songs × 24 columns**, ready for real analysis.

---

## 🔍 Step 2: Exploring the Data (EDA)

Before jumping into business questions, I explored the shape of the dataset to understand what I was working with:

- **2,074 unique artists** — meaning most artists have released more than one track or album
- **17,524 unique track names** — some song titles repeat because different artists can release songs with the same name
- **11,790 unique albums**
- **3 album types**: regular albums, singles, and compilations

---

## 🎯 Step 3: Answering 15 Real Business Questions

This is the core of the project — I framed the analysis around business-style questions, the kind a music platform's analytics team might actually be asked, and answered each one with SQL:

| # | Business Question | What I Found |
|---|---|---|
| 1 | Which tracks are true hits (1B+ streams)? | **316 unique tracks** crossed the 1-billion-stream mark |
| 2 | How are albums and artists connected? | Confirmed artists often contribute to multiple albums, and albums often have multiple contributing artists |
| 3 | How much engagement do licensed tracks get? | Licensed content generated **497+ million comments** in total |
| 4 | How many tracks are released as standalone singles? | **4,973 tracks** were released as singles rather than full albums |
| 5 | Who are the most productive artists? | Ranked every artist by total number of tracks released |
| 6 | Which albums are most "danceable"? | Calculated average danceability score per album |
| 7 | Which tracks have the highest energy? | Identified the top 5 highest-energy tracks in the dataset |
| 8 | Do official videos perform better? | **15,634 tracks** have official videos — analyzed their views and likes performance |
| 9 | Which albums are most popular overall? | Ranked albums by total accumulated views |
| 10 | Spotify vs YouTube — where does each song perform better? | Compared per-track streaming numbers across both platforms |
| 11 | What are each artist's top 3 songs? | Used ranking logic to find every artist's 3 most-viewed tracks |
| 12 | Which tracks feel more "live" than average? | Flagged tracks with above-average liveness scores |
| 13 | How much do energy levels vary within an album? | Measured the gap between the most and least energetic track per album |
| 14 | Which tracks are highest "energy per unit of liveness"? | Built a custom ratio to highlight musically intense tracks |
| 15 | How does audience engagement build up over time? | Tracked cumulative likes as views increase, to see engagement growth patterns |

---

## 📊 Step 4: Building Key Performance Indicators (KPIs)

Beyond the deep-dive questions, I built a set of headline KPIs — the kind of numbers a manager would want on a single dashboard view:

**Streaming KPIs**
- Total Streams (across all songs)
- Average Streams per Track
- Number of Tracks Above 1 Billion Streams

**Engagement KPIs**
- Total Views, Total Likes, Total Comments

**Audio Feature KPIs**
- Average Danceability, Average Energy, Average Liveness

**Platform KPI**
- Spotify vs. YouTube — what percentage of songs are mostly played on each platform

---

## 🛠️ SQL Techniques Used

This project intentionally goes beyond basic `SELECT` statements to demonstrate real analyst-level SQL:

- **Aggregate functions** — `SUM`, `AVG`, `COUNT`, `MAX`, `MIN`
- **GROUP BY** — for per-artist, per-album, and per-track breakdowns
- **Conditional aggregation** — using `CASE WHEN` to split streaming numbers by platform
- **Subqueries** — comparing individual tracks against dataset-wide averages
- **Window functions** — `DENSE_RANK() OVER()` for top-3-per-artist rankings, and `SUM() OVER()` for running totals
- **CTEs (Common Table Expressions)** — to cleanly calculate energy differences within albums
- **Data cleaning in SQL** — type conversion, anomaly detection, and safe deletion using `SQL_SAFE_UPDATES`

---

## 💡 Key Takeaways

- A relatively small number of tracks (316) account for the "billion-stream club," meaning viral success is rare and concentrated
- Licensed and official-video content tends to drive significantly higher engagement
- Artists and albums have a many-to-many relationship — collaborations and multi-artist albums are common
- Platform preference (Spotify vs YouTube) varies meaningfully by track, which has real implications for where an artist or label should focus promotion

---

## 📁 What's in This Repository

| File | Description |
|---|---|
| `cleaned_dataset.csv` | The cleaned dataset used for this analysis (20,593 songs × 24 columns) |
| `01_INTRO_ETL_EDA.sql` | Database setup, data import, cleaning, and exploratory analysis |
| `02_objectives.sql` | 15 business-question-driven SQL queries |
| `03_KPIs.sql` | Headline KPI queries (streaming, engagement, audio features, platform share) |
| `Spotify_SQL_Project.pptx` | Presentation summarizing the project, process, and findings |

---

## 🛠️ Tools Used

- **MySQL** (MySQL Workbench / CLI) — schema design, data cleaning, querying
- **SQL** — aggregate functions, window functions, CTEs, conditional logic
- **Dataset source**: Kaggle (Spotify & YouTube combined dataset)

---

## 🙋 About This Project

This is part of my ongoing data analytics portfolio as I transition from a BBA Finance background into Data Analytics. This project was built specifically to practice and demonstrate **intermediate-to-advanced SQL** — going beyond simple queries into window functions, CTEs, and real business-style questions, the kind asked in Data Analyst and BI interviews.

More projects (Excel, Python, and dashboarding) are part of the same portfolio.

**Connect with me:** *(linkedin.com/in/analyst-mudassar)*
