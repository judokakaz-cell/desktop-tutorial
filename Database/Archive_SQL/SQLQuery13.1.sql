USE TourismAgency;
GO

SELECT
    ClientID,
    ClientCode,
    FullName,
    Phone,
    Email,
    IsActive
FROM dbo.Clients
WHERE IsActive = 0;
GO