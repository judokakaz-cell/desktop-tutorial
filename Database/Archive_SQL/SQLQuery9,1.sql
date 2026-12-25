USE TourismAgency;
GO

-- 1. Узнаём, какое поле запрещает дубликаты
SELECT
    i.name AS [Ограничение],
    c.name AS [Столбец],
    i.is_unique AS [Уникальный]
FROM sys.indexes i
INNER JOIN sys.index_columns ic
    ON i.object_id = ic.object_id
    AND i.index_id = ic.index_id
INNER JOIN sys.columns c
    ON ic.object_id = c.object_id
    AND ic.column_id = c.column_id
WHERE i.object_id = OBJECT_ID('dbo.Destinations')
AND i.name = 'UQ_Destinations'
ORDER BY ic.key_ordinal;
GO

-- 2. Смотрим все записи таблицы
SELECT *
FROM dbo.Destinations
ORDER BY DestinationID;
GO

-- 3. Ищем дубликаты по уникальному полю
-- (название поля определим по результату первого запроса)