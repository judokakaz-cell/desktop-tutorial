USE TourismAgency;
GO

SELECT 'Bookings' AS TableName, Status, COUNT(*) AS Total
FROM Bookings
GROUP BY Status

UNION ALL

SELECT 'TourDepartures', Status, COUNT(*)
FROM TourDepartures
GROUP BY Status