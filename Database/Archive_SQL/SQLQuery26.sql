USE TourismAgency;
GO

SELECT 'Clients' AS TableName, COUNT(*) AS RecordCount FROM Clients
UNION ALL SELECT 'Employees', COUNT(*) FROM Employees
UNION ALL SELECT 'TourOperators', COUNT(*) FROM TourOperators
UNION ALL SELECT 'Destinations', COUNT(*) FROM Destinations
UNION ALL SELECT 'Hotels', COUNT(*) FROM Hotels
UNION ALL SELECT 'Tours', COUNT(*) FROM Tours
UNION ALL SELECT 'TourDepartures', COUNT(*) FROM TourDepartures
UNION ALL SELECT 'Bookings', COUNT(*) FROM Bookings
UNION ALL SELECT 'Tourists', COUNT(*) FROM Tourists
UNION ALL SELECT 'BookingTourists', COUNT(*) FROM BookingTourists
UNION ALL SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL SELECT 'AdditionalServices', COUNT(*) FROM AdditionalServices
UNION ALL SELECT 'BookingServices', COUNT(*) FROM BookingServices
UNION ALL SELECT 'Reviews', COUNT(*) FROM Reviews
UNION ALL SELECT 'Complaints', COUNT(*) FROM Complaints;