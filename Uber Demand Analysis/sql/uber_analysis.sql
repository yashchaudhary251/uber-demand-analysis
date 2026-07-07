CREATE DATABASE uber_analytics;
USE uber_analytics;



-- Business Question 1

-- How many Uber pickups do we have in our database?

SELECT COUNT(*)
FROM uber_data;

-- Insight:
-- The dataset contains 400,244 pickup records.


-- Business Question 2

-- How many unique Uber Bases are operating?

SELECT COUNT(DISTINCT Base)
FROM uber_data;

-- Insight:
-- There are 4 unique Uber Bases operating.


-- Business Question 3

-- How many pickups did each Base handle?

SELECT Base, COUNT(*) AS Total_Pickups
FROM uber_data
GROUP BY Base
ORDER BY COUNT(*) DESC;

-- Base B02598 is responsible for the highest pickup volume,
-- suggesting this base experiences the greatest customer demand.
-- Driver allocation and fleet availability should be prioritized
-- at this base to maintain service quality during peak periods.



-- Which are the Top 3 busiest Uber Bases?

SELECT Base,COUNT(*) AS Total_Pickups
FROM uber_data
GROUP BY Base
ORDER BY COUNT(*) DESC
LIMIT 3 ;

-- Business Insight:
-- The top three Uber bases (B02598, B02617, and B02682)
-- account for the highest pickup volumes in the dataset.
-- These bases should be prioritized for driver deployment
-- and fleet management during peak demand periods.


-- How many pickups happened on each weekday?

SELECT Weekday_Name,COUNT(*) AS Total_Pickups
FROM uber_data
GROUP BY Weekday_Name

-- Which weekday had the highest number of pickups?

SELECT Weekday_Name,COUNT(*) AS Total_Pickups
FROM uber_data
GROUP BY Weekday_Name
ORDER BY Total_Pickups DESC
LIMIT 1 ;

-- Business Insight:
-- Wednesday recorded the highest number of Uber pickups,
-- indicating it is the busiest weekday. Driver availability
-- and fleet planning should be strengthened on Thursdays
-- to meet higher customer demand.

-- How many pickups happened in each month?

SELECT Month , COUNT(*) AS Total_pickups
FROM uber_data
GROUP BY Month
ORDER BY Total_pickups DESC;


-- Which hour had the highest number of Uber pickups in April?

SELECT Hour , COUNT(*) AS Total_pickups
FROM uber_data
GROUP BY Hour
ORDER BY Total_pickups DESC;


-- How many pickups happened during each hour on each weekday?

SELECT Weekday_Name,Hour,COUNT(*) AS Total_Pickups
FROM uber_data
GROUP BY Weekday_Name, Hour
ORDER BY Weekday_Name, Hour;


-- Which weekday and hour combination has the highest number of Uber pickups?

SELECT Weekday_Name,Hour,COUNT(*) AS Total_Pickups
FROM uber_data
GROUP BY Weekday_Name, Hour
ORDER BY Total_pickups DESC
LIMIT 1;

-- Which Uber Base was busiest during the evening hours (5 PM to 9 PM)?

SELECT Base, COUNT(*) AS Total_pickups
FROM uber_data
WHERE Hour BETWEEN 17 AND 21 
GROUP BY Base
ORDER BY Total_pickups
LIMIT 1;


-- Which Uber Base has the highest demand on weekends?

SELECT Base,COUNT(*) 
FROM uber_data
WHERE Weekday_Name = 'Saturday' OR Weekday_Name = 'Sunday'
GROUP BY Base 

-- Which are the Top 3 busiest Base + Hour combinations?

SELECT Base,Hour,COUNT(*) AS Total_pickups
FROM uber_data
GROUP BY Base , Hour
ORDER BY Total_pickups DESC
LIMIT 3 ;

-- Which weekday has the highest demand during the evening hours (5 PM–9 PM)?

SELECT Weekday_Name , COUNT(*) AS Total_pickups 
FROM uber_data
WHERE Hour BETWEEN 17 AND 20 
GROUP BY Weekday_Name
ORDER BY Total_pickups DESC;
