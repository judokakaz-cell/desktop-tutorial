USE [TourismAgency];
GO

INSERT INTO dbo.Tours
    (OperatorID, DestinationID, HotelID, TourName, HolidayType,
     Transport, DurationDays, BasePrice, Description)
SELECT
    op.OperatorID,
    d.DestinationID,
    h.HotelID,
    v.TourName,
    v.HolidayType,
    v.Transport,
    v.DurationDays,
    v.BasePrice,
    v.Description
FROM (VALUES
    (N'Мир путешествий', N'Турция', N'Анталья', N'Sea Star Hotel',
     N'Пляжный отдых в Анталье', N'Пляжный', N'Самолёт', 7, 85000.00, N'Турция на 7 дней'),
    (N'Море туров', N'Египет', N'Хургада', N'Red Sea Resort',
     N'Отдых в Хургаде', N'Пляжный', N'Самолёт', 10, 95000.00, N'Египет на 10 дней'),
    (N'Планета отдыха', N'Таиланд', N'Пхукет', N'Tropical Phuket',
     N'Островной отдых на Пхукете', N'Экзотический', N'Самолёт', 12, 125000.00, N'Таиланд на 12 дней')
) AS v(OperatorName, Country, City, HotelName, TourName, HolidayType,
       Transport, DurationDays, BasePrice, Description)
JOIN dbo.TourOperators op ON op.OperatorName = v.OperatorName
JOIN dbo.Destinations d ON d.Country = v.Country AND d.City = v.City
JOIN dbo.Hotels h ON h.HotelName = v.HotelName
                 AND h.DestinationID = d.DestinationID;
GO

SELECT TourID, TourName, DurationDays, BasePrice
FROM dbo.Tours
ORDER BY TourID;
GO