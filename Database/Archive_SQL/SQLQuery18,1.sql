SELECT Country, City, COUNT(*) AS Cnt
FROM Destinations GROUP BY Country, City HAVING COUNT(*) > 1