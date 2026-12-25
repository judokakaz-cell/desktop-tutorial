USE TourismAgency;
GO

SELECT
    COUNT(*) AS TotalRows,
    MAX(LEN(ClientCode)) AS MaxClientCode,
    MAX(LEN(FullName)) AS MaxFullName,
    MAX(LEN(Phone)) AS MaxPhone,
    MAX(LEN(Email)) AS MaxEmail
FROM dbo.Clients;
GO