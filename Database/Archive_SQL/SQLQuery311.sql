USE TourismAgency;
GO

SELECT TOP 10
    ClientID,
    ClientCode,
    FullName,
    Phone,
    Email
FROM dbo.Clients
ORDER BY ClientID;
GO