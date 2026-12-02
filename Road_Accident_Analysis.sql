
-- 1. Total Number of Accidents
SELECT COUNT(*) AS Total_Accidents
FROM Road_Accident;

-- 2. Total Casualties
SELECT SUM(Number_of_Casualties) AS Total_Casualties
FROM Road_Accident;

-- 3. Accidents by Vehicle Type
SELECT Vehicle_Type,
       COUNT(*) AS Total_Accidents
FROM Road_Accident
GROUP BY Vehicle_Type
ORDER BY Total_Accidents DESC;

-- 4. Accidents by Road Type
SELECT Road_Type,
       COUNT(*) AS Total_Accidents
FROM Road_Accident
GROUP BY Road_Type
ORDER BY Total_Accidents DESC;

-- 5. Accidents by Weather Conditions
SELECT Weather_Conditions,
       COUNT(*) AS Total_Accidents
FROM Road_Accident
GROUP BY Weather_Conditions;

-- 6. Accidents by Light Conditions
SELECT Light_Conditions,
       COUNT(*) AS Total_Accidents
FROM Road_Accident
GROUP BY Light_Conditions;

-- 7. Monthly Accident Trends
SELECT MONTH(Accident_Date) AS Accident_Month,
       COUNT(*) AS Total_Accidents
FROM Road_Accident
GROUP BY MONTH(Accident_Date)
ORDER BY Accident_Month;

-- 8. Accidents by Severity
SELECT Accident_Severity,
       COUNT(*) AS Total_Accidents
FROM Road_Accident
GROUP BY Accident_Severity;

-- 9. Urban vs Rural Accidents
SELECT Urban_or_Rural_Area,
       COUNT(*) AS Total_Accidents
FROM Road_Accident
GROUP BY Urban_or_Rural_Area;

-- 10. Top 5 Accident-Prone Locations
SELECT TOP 5 Local_Authority,
       COUNT(*) AS Total_Accidents
FROM Road_Accident
GROUP BY Local_Authority
ORDER BY Total_Accidents DESC;
