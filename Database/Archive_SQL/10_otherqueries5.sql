USE [TourismAgency];
GO

INSERT INTO dbo.Hotels
    (DestinationID, HotelName, Stars, Address, MealPlan, Description)
SELECT
    d.DestinationID,
    v.HotelName,
    v.Stars,
    v.Address,
    v.MealPlan,
    v.Description
FROM (VALUES
    (N'Турция', N'Анталья', N'Sea Star Hotel', 5, N'Анталья, Турция', N'All Inclusive', N'Пляжный отель'),
    (N'Египет', N'Хургада', N'Red Sea Resort', 4, N'Хургада, Египет', N'All Inclusive', N'Отель у Красного моря'),
    (N'Таиланд', N'Пхукет', N'Tropical Phuket', 4, N'Пхукет, Таиланд', N'Завтрак', N'Отель для островного отдыха')
) AS v(Country, City, HotelName, Stars, Address, MealPlan, Description)
JOIN dbo.Destinations d
    ON d.Country = v.Country
    AND d.City = v.City;
GO

SELECT HotelID, HotelName, Stars, MealPlan
FROM dbo.Hotels
ORDER BY HotelID;
GO