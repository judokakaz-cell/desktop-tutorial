USE TourismAgency;
GO

SELECT
    name,
    is_identity
FROM sys.columns
WHERE object_id = OBJECT_ID('dbo.Destinations')
AND name = 'DestinationID';
GO