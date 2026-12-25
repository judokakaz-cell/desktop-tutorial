USE TourismAgency;
GO

DECLARE @Price DECIMAL(10,2);
DECLARE @ExpectedCost DECIMAL(10,2);

SELECT @Price = PricePerPerson
FROM TourDepartures
WHERE DepartureID = 1;

SET @ExpectedCost = @Price * 2 * 0.90;

BEGIN TRANSACTION;

EXEC dbo.usp_ОформитьБронированиеТура
    @ClientID = 1,
    @DepartureID = 1,
    @EmployeeID = 1,
    @TouristCount = 2,
    @Discount = 10,
    @Comments = N'Тест расчета стоимости';

SELECT TOP 1
    BookingNumber,
    TouristCount,
    Discount,
    TourCost,
    @ExpectedCost AS ExpectedCost
FROM Bookings
WHERE Comments = N'Тест расчета стоимости'
ORDER BY BookingID DESC;

ROLLBACK TRANSACTION;

PRINT N'Тест завершён. Тестовая запись отменена.';