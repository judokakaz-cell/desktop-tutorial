USE TourismAgency;
GO

SELECT
    DepartureID,
    Capacity,
    (
        SELECT ISNULL(SUM(TouristCount), 0)
        FROM Bookings
        WHERE Bookings.DepartureID = TourDepartures.DepartureID
          AND Status IN (N'Новая', N'Подтверждена')
    ) AS BookedPlaces,
    Capacity - (
        SELECT ISNULL(SUM(TouristCount), 0)
        FROM Bookings
        WHERE Bookings.DepartureID = TourDepartures.DepartureID
          AND Status IN (N'Новая', N'Подтверждена')
    ) AS FreePlaces
FROM TourDepartures
WHERE DepartureID = 1;