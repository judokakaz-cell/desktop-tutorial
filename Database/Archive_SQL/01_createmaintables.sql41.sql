USE TourismAgency;
GO

/* 1. Общая информация о таблицах */
SELECT
    TABLE_SCHEMA AS [Схема],
    TABLE_NAME AS [Название таблицы]
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

/* 2. Количество записей во всех таблицах */
DECLARE @sql NVARCHAR(MAX) = N'';

SELECT @sql = @sql +
    N'SELECT N''' + TABLE_SCHEMA + N'.' + TABLE_NAME +
    N''' AS [Таблица], COUNT(*) AS [Количество записей] FROM ' +
    QUOTENAME(TABLE_SCHEMA) + N'.' + QUOTENAME(TABLE_NAME) +
    N';' + CHAR(13)
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

EXEC sp_executesql @sql;

/* 3. Проверка структуры AdditionalServices */
SELECT
    COLUMN_NAME AS [Столбец],
    DATA_TYPE AS [Тип данных],
    CHARACTER_MAXIMUM_LENGTH AS [Максимальная длина],
    IS_NULLABLE AS [Допускает NULL]
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'AdditionalServices'
ORDER BY ORDINAL_POSITION;

/* 4. Проверка загруженных услуг */
SELECT *
FROM dbo.AdditionalServices
ORDER BY ServiceID;

/* 5. Проверка повторяющихся ServiceID */
SELECT
    ServiceID,
    COUNT(*) AS [Количество]
FROM dbo.AdditionalServices
GROUP BY ServiceID
HAVING COUNT(*) > 1;

/* 6. Проверка пустых названий услуг */
SELECT *
FROM dbo.AdditionalServices
WHERE ServiceName IS NULL
   OR LTRIM(RTRIM(ServiceName)) = '';

/* 7. Итоговое количество услуг */
SELECT
    COUNT(*) AS [Всего услуг],
    COUNT(DISTINCT ServiceID) AS [Уникальных ID],
    MIN(BasePrice) AS [Минимальная цена],
    MAX(BasePrice) AS [Максимальная цена]
FROM dbo.AdditionalServices;
GO