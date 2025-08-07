-- Identify top 5 crops by average yield per state

SELECT 
  State, 
  Crop, 
  ROUND(AVG(Yield), 2) AS Avg_Yield
FROM crop_data
WHERE Yield IS NOT NULL
GROUP BY State, Crop
ORDER BY Avg_Yield DESC
LIMIT 5;



