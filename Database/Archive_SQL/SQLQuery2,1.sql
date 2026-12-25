USE TourismAgency;
GO

SELECT
    COUNT(*) AS КоличествоЗаписей,
    MAX(DestinationID) AS МаксимальныйID
FROM dbo.Destinations;
GO