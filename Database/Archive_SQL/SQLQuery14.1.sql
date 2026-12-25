USE TourismAgency;
GO

SELECT
    COUNT(*) AS КоличествоУчебныхКлиентов,
    MIN(ClientID) AS МинимальныйID,
    MAX(ClientID) AS МаксимальныйID
FROM dbo.Clients
WHERE ClientCode LIKE 'CL-%';
GO