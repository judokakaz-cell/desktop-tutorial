USE TourismAgency;
GO

SELECT
    c.name AS Столбец,
    c.is_identity AS АвтоID,
    (SELECT COUNT(*) FROM dbo.Clients) AS КоличествоЗаписей,
    (SELECT MAX(ClientID) FROM dbo.Clients) AS МаксимальныйID
FROM sys.columns c
WHERE c.object_id = OBJECT_ID('dbo.Clients')
AND c.name = 'ClientID';
GO