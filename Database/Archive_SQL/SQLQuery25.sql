USE TourismAgency;
GO

SELECT
    BookingID,
    BookingNumber,
    TouristCount,
    Status,
    Comments
FROM Bookings
WHERE DepartureID = 1
ORDER BY BookingID DESC;