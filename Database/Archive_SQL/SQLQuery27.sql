USE TourismAgency;
GO

-- 1. Проверка статусов выездов
SELECT
    DepartureID,
    Status,
    Capacity
FROM TourDepartures
ORDER BY DepartureID;

-- 2. Проверка бронирований по выездам
SELECT
    DepartureID,
    COUNT(*) AS BookingCount,
    SUM(CASE
        WHEN Status IN (N'Новая', N'Подтверждена')
        THEN TouristCount ELSE 0
    END) AS BookedTourists
FROM Bookings
GROUP BY DepartureID
ORDER BY DepartureID;

-- 3. Проверка процедуры
SELECT
    name AS ProcedureName,
    create_date,
    modify_date
FROM sys.procedures
WHERE name = N'usp_ОформитьБронированиеТура';

-- 4. Проверка количества таблиц
SELECT COUNT(*) AS TableCount
FROM sys.tables
WHERE is_ms_shipped = 0;