USE TourismAgency;
GO

SELECT
    COUNT(*) AS TotalClients
FROM dbo.Clients;

SELECT
    ClientCode,
    COUNT(*) AS DuplicateCount
FROM dbo.Clients
GROUP BY ClientCode
HAVING COUNT(*) > 1;
GO