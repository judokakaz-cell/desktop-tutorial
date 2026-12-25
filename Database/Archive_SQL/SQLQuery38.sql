USE TourismAgency;
GO

SELECT
    DepartureID,
    Status,
    Capacity
FROM TourDepartures
ORDER BY DepartureID;