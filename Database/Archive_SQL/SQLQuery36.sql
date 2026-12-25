USE TourismAgency;
GO

EXEC dbo.usp_ОформитьБронированиеТура
    @ClientID = 1,
    @DepartureID = 1,
    @EmployeeID = 1,
    @TouristCount = 1,
    @Discount = 60,
    @Comments = N'Тест недопустимой скидки';