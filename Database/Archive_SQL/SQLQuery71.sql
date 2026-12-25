USE TourismAgency;
GO

SELECT COUNT(*) AS КоличествоКлиентов
FROM dbo.Clients;
GO

SELECT TOP 10 *
FROM dbo.Clients
ORDER BY ClientID;
GO