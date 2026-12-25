USE TourismAgency;
GO

-- Сохраняем исходные значения
DECLARE @ClientActive BIT;
DECLARE @EmployeeActive BIT;
DECLARE @TourActive BIT;

SELECT @ClientActive = IsActive
FROM Clients WHERE ClientID = 1;

SELECT @EmployeeActive = IsActive
FROM Employees WHERE EmployeeID = 1;

SELECT @TourActive = t.IsActive
FROM Tours t
JOIN TourDepartures d ON d.TourID = t.TourID
WHERE d.DepartureID = 3;

BEGIN TRY

    -- ТЕСТ 1: Неактивный клиент
    UPDATE Clients SET IsActive = 0 WHERE ClientID = 1;

    BEGIN TRY
        EXEC dbo.usp_ОформитьБронированиеТура
            @ClientID = 1,
            @DepartureID = 3,
            @EmployeeID = 1,
            @TouristCount = 1,
            @Discount = 0;
    END TRY
    BEGIN CATCH
        PRINT N'Тест 1: ' + ERROR_MESSAGE();
    END CATCH;

    UPDATE Clients SET IsActive = @ClientActive
    WHERE ClientID = 1;

    -- ТЕСТ 2: Неактивный сотрудник
    UPDATE Employees SET IsActive = 0 WHERE EmployeeID = 1;

    BEGIN TRY
        EXEC dbo.usp_ОформитьБронированиеТура
            @ClientID = 1,
            @DepartureID = 3,
            @EmployeeID = 1,
            @TouristCount = 1,
            @Discount = 0;
    END TRY
    BEGIN CATCH
        PRINT N'Тест 2: ' + ERROR_MESSAGE();
    END CATCH;

    UPDATE Employees SET IsActive = @EmployeeActive
    WHERE EmployeeID = 1;

    -- ТЕСТ 3: Неактивный тур
    UPDATE Tours SET IsActive = 0
    WHERE TourID = 3;

    BEGIN TRY
        EXEC dbo.usp_ОформитьБронированиеТура
            @ClientID = 1,
            @DepartureID = 3,
            @EmployeeID = 1,
            @TouristCount = 1,
            @Discount = 0;
    END TRY
    BEGIN CATCH
        PRINT N'Тест 3: ' + ERROR_MESSAGE();
    END CATCH;

    UPDATE Tours SET IsActive = @TourActive
    WHERE TourID = 3;

END TRY
BEGIN CATCH
    UPDATE Clients SET IsActive = @ClientActive WHERE ClientID = 1;
    UPDATE Employees SET IsActive = @EmployeeActive WHERE EmployeeID = 1;
    UPDATE Tours SET IsActive = @TourActive WHERE TourID = 3;

    THROW;
END CATCH;

PRINT N'Тестирование завершено. Исходные значения восстановлены.';