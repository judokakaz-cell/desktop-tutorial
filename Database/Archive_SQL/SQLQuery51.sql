USE TourismAgency;
GO

SELECT
    ClientCode,
    FullName
FROM dbo.Clients
WHERE ClientCode NOT LIKE 'CL-000%'
ORDER BY ClientID;
GO