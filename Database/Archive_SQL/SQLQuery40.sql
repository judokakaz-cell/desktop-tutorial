USE TourismAgency;
GO

EXEC dbo.usp_ОформитьБронированиеТура
    @ClientID = 1,
    @DepartureID = 3,
    @EmployeeID = 1,
    @TouristCount = 1,
    @Discount = 0,
    @Comments = N'Тест закрытого выезда';