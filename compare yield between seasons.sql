-- Compare yield between seasons (Kharif vs Rabi) for a specific crop 

-- See all unique crop names
SELECT DISTINCT Crop FROM crop_data;


-- See all season names
SELECT DISTINCT Season FROM crop_data;

SELECT
    LOWER(TRIM(Season)) AS Normalized_Season,
    ROUND(AVG(Yield), 4) AS Avg_Yield,
    ROUND(MIN(Yield), 4) AS Min_Yield,
    ROUND(MAX(Yield), 4) AS Max_Yield,
    COUNT(*) AS Samples_Count
FROM crop_data
WHERE 
    LOWER(Crop) LIKE '%rice%'
    AND LOWER(TRIM(Season)) IN ('kharif', 'rabi')
    AND Yield IS NOT NULL
GROUP BY Normalized_Season
ORDER BY Avg_Yield DESC;
