USE TourismAgency;
GO

-- 1. Количество клиентов
SELECT COUNT(*) AS TotalClients
FROM dbo.Clients;
GO

-- 2. Последние 20 записей
SELECT TOP 20 *
FROM dbo.Clients
ORDER BY ClientID DESC;
GO

-- 3. Проверка дубликатов
SELECT ClientCode, COUNT(*) AS DuplicateCount
FROM dbo.Clients
GROUP BY ClientCode
HAVING COUNT(*) > 1;
GO

-- 4. Проверка пустых обязательных полей
SELECT
    SUM(CASE WHEN FullName IS NULL OR FullName = '' THEN 1 ELSE 0 END) AS EmptyNames,
    SUM(CASE WHEN Phone IS NULL OR Phone = '' THEN 1 ELSE 0 END) AS EmptyPhones
FROM dbo.Clients;
GO