-- Rank districts by production consistency (low variance) 

SELECT 
    State,
    Crop,
    VARIANCE(Production) AS Production_Variance,
    AVG(Production) AS Avg_Production,
    COUNT(*) AS Records_Count
FROM crop_data
GROUP BY State, Crop
HAVING COUNT(*) > 3  
ORDER BY Production_Variance ASC
LIMIT 10;