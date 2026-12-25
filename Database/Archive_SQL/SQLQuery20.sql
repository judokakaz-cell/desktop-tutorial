CREATE OR ALTER PROCEDURE dbo.usp_ОформитьБронированиеТура
    @ClientID INT,
    @DepartureID INT,
    @EmployeeID INT,
    @TouristCount INT,
    @Discount DECIMAL(5,2) = 0,
    @Comments NVARCHAR(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @Capacity INT;
        DECLARE @Price DECIMAL(18,2);
        DECLARE @DepartureStatus NVARCHAR(60);
        DECLARE @TourID INT;
        DECLARE @TourCost DECIMAL(18,2);
        DECLARE @BookingNumber NVARCHAR(60);
        DECLARE @NextNumber INT;
        DECLARE @YearText NVARCHAR(4);

        IF @TouristCount <= 0
            THROW 50001, N'Количество туристов должно быть больше нуля.', 1;

        IF @Discount < 0 OR @Discount > 50
            THROW 50002, N'Скидка должна быть от 0 до 50%.', 1;

        IF NOT EXISTS (
            SELECT 1 FROM Clients
            WHERE ClientID = @ClientID AND IsActive = 1
        )
            THROW 50003, N'Клиент не найден или неактивен.', 1;

        IF NOT EXISTS (
            SELECT 1 FROM Employees
            WHERE EmployeeID = @EmployeeID AND IsActive = 1
        )
            THROW 50004, N'Сотрудник не найден или неактивен.', 1;

        SELECT
            @Capacity = Capacity,
            @Price = PricePerPerson,
            @DepartureStatus = Status,
            @TourID = TourID
        FROM TourDepartures WITH (UPDLOCK, HOLDLOCK)
        WHERE DepartureID = @DepartureID;

        IF @Capacity IS NULL
            THROW 50005, N'Отправление не найдено.', 1;

        IF @DepartureStatus <> N'Открыт'
            THROW 50006, N'Отправление недоступно для бронирования.', 1;

        IF NOT EXISTS (
            SELECT 1 FROM Tours
            WHERE TourID = @TourID AND IsActive = 1
        )
            THROW 50007, N'Тур неактивен.', 1;

        IF @TouristCount + ISNULL((
            SELECT SUM(TouristCount)
            FROM Bookings
            WHERE DepartureID = @DepartureID
              AND Status IN (N'Новая', N'Подтверждена')
        ), 0) > @Capacity
            THROW 50008, N'Недостаточно свободных мест.', 1;

        SET @TourCost =
            @Price * @TouristCount * (1 - @Discount / 100);

        SET @YearText = CONVERT(NVARCHAR(4), YEAR(GETDATE()));

        SELECT @NextNumber =
            ISNULL(MAX(TRY_CONVERT(INT, RIGHT(BookingNumber, 6))), 0) + 1
        FROM Bookings WITH (UPDLOCK, HOLDLOCK)
        WHERE BookingNumber LIKE N'TA-' + @YearText + N'-%';

        SET @BookingNumber =
            N'TA-' + @YearText + N'-' +
            RIGHT(N'000000' + CONVERT(NVARCHAR(6), @NextNumber), 6);

        INSERT INTO Bookings (
            BookingNumber,
            ClientID,
            DepartureID,
            EmployeeID,
            TouristCount,
            Discount,
            TourCost,
            Status,
            Comments
        )
        VALUES (
            @BookingNumber,
            @ClientID,
            @DepartureID,
            @EmployeeID,
            @TouristCount,
            @Discount,
            @TourCost,
            N'Новая',
            @Comments
        );

        COMMIT TRANSACTION;

        SELECT
            SCOPE_IDENTITY() AS BookingID,
            @BookingNumber AS BookingNumber,
            @TouristCount AS TouristCount,
            @Discount AS Discount,
            @TourCost AS TourCost,
            N'Новая' AS Status;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;