USE TourismAgency;
GO

SELECT
    b.BookingID,
    b.BookingNumber,
    b.DepartureID,
    b.TouristCount,
    b.Discount,
    b.TourCost,
    b.Status,
    td.Capacity,
    td.PricePerPerson,
    td.Status AS DepartureStatus
FROM Bookings b
INNER JOIN TourDepartures td
    ON b.DepartureID = td.DepartureID
ORDER BY b.BookingID;