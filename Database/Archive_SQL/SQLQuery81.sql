USE TourismAgency;
GO

SELECT
    ClientCode,
    COUNT(*) AS Количество
FROM dbo.Clients
GROUP BY ClientCode
HAVING COUNT(*) > 1;
GO