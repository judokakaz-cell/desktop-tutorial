USE TourismAgency;
GO

-- 1. Общее количество клиентов и диапазон ID
SELECT
    COUNT(*) AS TotalClients,
    MIN(ClientID) AS MinID,
    MAX(ClientID) AS MaxID
FROM dbo.Clients;
GO

-- 2. Проверка дубликатов ClientCode
SELECT
    ClientCode,
    COUNT(*) AS DuplicateCount
FROM dbo.Clients
GROUP BY ClientCode
HAVING COUNT(*) > 1;
GO

-- 3. Проверка длины Email
SELECT
    MAX(LEN(Email)) AS MaxEmailLength,
    MAX(DATALENGTH(Email)) AS MaxEmailBytes
FROM dbo.Clients;
GO

-- 4. Проверка пустых обязательных значений
SELECT
    SUM(CASE WHEN FullName IS NULL OR FullName = '' THEN 1 ELSE 0 END) AS EmptyNames,
    SUM(CASE WHEN Phone IS NULL OR Phone = '' THEN 1 ELSE 0 END) AS EmptyPhones,
    SUM(CASE WHEN Email IS NULL OR Email = '' THEN 1 ELSE 0 END) AS EmptyEmails
FROM dbo.Clients;
GO

-- 5. Проверка последних добавленных записей
SELECT TOP 10
    ClientID,
    ClientCode,
    FullName,
    Email,
    RegistrationDate
FROM dbo.Clients
ORDER BY ClientID DESC;
GO

-- 6. Проверка структуры таблицы
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Clients'
ORDER BY ORDINAL_POSITION;
GO