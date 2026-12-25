USE TourismAgency;
GO

EXEC dbo.usp_ОформитьБронированиеТура
    @ClientID = 1,
    @DepartureID = 1,
    @EmployeeID = 1,
    @TouristCount = 0,
    @Discount = 0,
    @Comments = N'Тест нулевого количества туристов';