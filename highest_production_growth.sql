-- List states with highest production growth between 2010 and 2020
 
SELECT 
    State,
    SUM(CASE WHEN Crop_Year = 2020 THEN Production ELSE 0 END) -
    SUM(CASE WHEN Crop_Year = 2010 THEN Production ELSE 0 END) AS Production_Growth
FROM crop_data
WHERE Crop_Year IN (2010, 2020)
GROUP BY State
ORDER BY Production_Growth DESC
LIMIT 10;