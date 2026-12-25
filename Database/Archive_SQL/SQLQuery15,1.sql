USE TourismAgency;
GO

-- 1. Количество записей
SELECT COUNT(*) AS TotalRows
FROM Destinations;

-- 2. Все данные таблицы
SELECT *
FROM Destinations
ORDER BY DestinationID;

-- 3. Проверка длины полей
SELECT
    MAX(LEN(Country)) AS MaxCountry,
    MAX(LEN(City)) AS MaxCity,
    MAX(LEN(Region)) AS MaxRegion,
    MAX(LEN(Description)) AS MaxDescription
FROM Destinations;

-- 4. Проверка дубликатов
SELECT Country, City, Region, COUNT(*) AS DuplicateCount
FROM Destinations
GROUP BY Country, City, Region
HAVING COUNT(*) > 1;

-- 5. Проверка пустых значений
SELECT
    SUM(CASE WHEN Country IS NULL OR Country = '' THEN 1 ELSE 0 END) AS EmptyCountry,
    SUM(CASE WHEN City IS NULL OR City = '' THEN 1 ELSE 0 END) AS EmptyCity,
    SUM(CASE WHEN Region IS NULL OR Region = '' THEN 1 ELSE 0 END) AS EmptyRegion
FROM Destinations;
GO