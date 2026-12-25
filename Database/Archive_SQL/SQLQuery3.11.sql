USE TourismAgency;
GO

SELECT *
FROM dbo.TourOperators
WHERE IsActive = 1;

SELECT *
FROM dbo.Destinations;

SELECT *
FROM dbo.Hotels
WHERE IsActive = 1;