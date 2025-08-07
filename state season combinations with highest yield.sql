-- Query state-season combinations with highest yield 

SELECT 
    State, 
    Season, 
    ROUND(AVG(Yield), 4) AS Avg_Yield,
    COUNT(*) AS Data_Points
FROM crop_data
GROUP BY State, Season
HAVING COUNT(*) > 5  
ORDER BY Avg_Yield DESC
LIMIT 10;