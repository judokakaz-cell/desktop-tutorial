USE [TourismAgency];
GO

INSERT INTO dbo.TourDepartures
    (TourID, StartDate, EndDate, DepartureCity, Capacity, PricePerPerson, Status)
SELECT
    TourID,
    DATEFROMPARTS(2027, 1, 10),
    DATEADD(DAY, DurationDays - 1, DATEFROMPARTS(2027, 1, 10)),
    N'Астана',
    20,
    BasePrice,
    N'Открыт'
FROM dbo.Tours;
GO

SELECT DepartureID, TourID, StartDate, EndDate,
       DepartureCity, Capacity, PricePerPerson
FROM dbo.TourDepartures
ORDER BY DepartureID;
GO