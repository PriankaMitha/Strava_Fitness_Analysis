-- Creating a database for strava fitness analysis
CREATE DATABASE strava_fitness;
-- Using the created database
USE strava_fitness;

-- Verifying data
SELECT * FROM strava_data;

-- Checking whether all rows are imported
SELECT COUNT(*) FROM strava_data;

-- 1. Total records, unique users, date range
SELECT COUNT(*) AS total_records,
       COUNT(DISTINCT Id) AS unique_users,
       MIN(ActivityDate) AS start_date,
       MAX(ActivityDate) AS end_date
  FROM strava_data;

-- 2. Average steps per user:
SELECT Id, AVG(TotalSteps) AS avg_steps
FROM strava_data
GROUP BY Id
ORDER BY avg_steps DESC;

-- 3. Average sleep duration (in minutes) per user
SELECT Id, AVG(TotalMinutesAsleep) AS avg_sleep_minutes
FROM strava_data
GROUP BY Id;

-- 4. Total calories burned per user
SELECT Id, SUM(Calories) AS total_calories
FROM strava_data
GROUP BY Id
ORDER BY  SUM(Calories) DESC;

-- 5. User Activity Summary : Total, average, and maximum steps per user
SELECT Id,
       COUNT(*) AS days_tracked,
       SUM(TotalSteps) AS total_steps,
       AVG(TotalSteps) AS avg_steps,
       MAX(TotalSteps) AS max_daily_steps
FROM strava_data
GROUP BY Id
ORDER BY total_steps DESC;

-- 6. Most Active Days : Top 10 days with highest total steps
SELECT ActivityDate, DAYNAME(ActivityDate) AS Day, TotalSteps, Id
FROM strava_data
ORDER BY TotalSteps DESC
LIMIT 10;

-- 7. Days with highest calories burned
SELECT ActivityDate, Calories, Id
FROM strava_data
ORDER BY Calories DESC
LIMIT 10;


