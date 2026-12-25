USE TourismAgency;
GO

SELECT
    COUNT(*) AS TotalClients,
    MIN(ClientID) AS MinID,
    MAX(ClientID) AS MaxID
FROM dbo.Clients;
GO