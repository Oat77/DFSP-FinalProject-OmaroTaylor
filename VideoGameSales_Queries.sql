-- Video Game Sales: analysis queries for Oracle FreeSQL
-- Run VideoGameSales_FreeSQL.sql and load the three tables first.
-- Sales are in millions of units.

-- Query 1: Sales by genre and region (research question 1)
SELECT g.Genre,
       SUM(s.NA_Sales) AS north_america,
       SUM(s.EU_Sales) AS europe,
       SUM(s.JP_Sales) AS japan,
       SUM(s.Other_Sales) AS other_regions
FROM GAMES g
JOIN REGIONAL_SALES s ON s.GAMES_Game_ID = g.Game_ID
GROUP BY g.Genre
ORDER BY north_america DESC;

-- Query 2: Sales by platform and region (research question 1)
SELECT g.Platform,
       SUM(s.NA_Sales) AS north_america,
       SUM(s.EU_Sales) AS europe,
       SUM(s.JP_Sales) AS japan,
       SUM(s.Other_Sales) AS other_regions
FROM GAMES g
JOIN REGIONAL_SALES s ON s.GAMES_Game_ID = g.Game_ID
GROUP BY g.Platform
ORDER BY north_america DESC;

-- Query 3: Average sales by critic rating band (research question 2)
SELECT g.Critic_Rating_Band,
       COUNT(*) AS number_of_games,
       ROUND(AVG(s.Global_Sales), 2) AS average_sales
FROM GAMES g
JOIN REGIONAL_SALES s ON s.GAMES_Game_ID = g.Game_ID
WHERE g.Critic_Score > 0
GROUP BY g.Critic_Rating_Band
ORDER BY average_sales DESC;

-- Query 4: Top 10 publishers by region (research question 3)
SELECT p.Publisher,
       SUM(s.Global_Sales) AS total_sales,
       SUM(s.NA_Sales) AS north_america,
       SUM(s.EU_Sales) AS europe,
       SUM(s.JP_Sales) AS japan,
       SUM(s.Other_Sales) AS other_regions
FROM PUBLISHERS p
JOIN REGIONAL_SALES s ON s.PUBLISHERS_Pub_ID = p.Pub_ID
GROUP BY p.Publisher
ORDER BY total_sales DESC
FETCH FIRST 10 ROWS ONLY;

-- Query 5: Sales by year of release (research question 4)
SELECT g.Year_of_Release,
       COUNT(*) AS number_of_games,
       SUM(s.Global_Sales) AS total_sales
FROM GAMES g
JOIN REGIONAL_SALES s ON s.GAMES_Game_ID = g.Game_ID
WHERE g.Year_of_Release <> 'N/A'
GROUP BY g.Year_of_Release
ORDER BY g.Year_of_Release;
