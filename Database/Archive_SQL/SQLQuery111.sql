USE TourismAgency;
GO

SELECT
    Phone,
    COUNT(*) AS Количество
FROM dbo.Clients
GROUP BY Phone
HAVING COUNT(*) > 1;
GO