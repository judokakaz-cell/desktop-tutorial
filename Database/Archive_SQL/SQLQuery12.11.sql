USE TourismAgency;
GO

SELECT
    IsActive,
    COUNT(*) AS Количество
FROM dbo.Clients
GROUP BY IsActive;
GO