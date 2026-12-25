USE tourismagency;
GO

SELECT 'Clients' AS TableName, COUNT(*) AS [КоличествоЗаписей] FROM dbo.Clients
UNION ALL
SELECT 'Destinations', COUNT(*) FROM dbo.Destinations
UNION ALL
SELECT 'Hotels', COUNT(*) FROM dbo.Hotels
UNION ALL
SELECT 'TourOperators', COUNT(*) FROM dbo.TourOperators
UNION ALL
SELECT 'Tours', COUNT(*) FROM dbo.Tours
UNION ALL
SELECT 'Bookings', COUNT(*) FROM dbo.Bookings
UNION ALL
SELECT 'Tourists', COUNT(*) FROM dbo.Tourists
UNION ALL
SELECT 'Payments', COUNT(*) FROM dbo.Payments
UNION ALL
SELECT 'Reviews', COUNT(*) FROM dbo.Reviews
UNION ALL
SELECT 'Complaints', COUNT(*) FROM dbo.Complaints;Ц1