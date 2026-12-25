USE TourismAgency;
GO

SELECT
    COUNT(*) AS TrainingClients,
    MIN(ClientCode) AS FirstCode,
    MAX(ClientCode) AS LastCode
FROM dbo.Clients
WHERE ClientCode LIKE 'CL-000%';
GO