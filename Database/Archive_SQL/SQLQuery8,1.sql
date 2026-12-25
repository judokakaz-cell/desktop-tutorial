USE TourismAgency;
GO

PRINT N'========== 1. ОБЩЕЕ КОЛИЧЕСТВО КЛИЕНТОВ ==========';
SELECT
    COUNT(*) AS [Всего клиентов]
FROM dbo.Clients;
GO

PRINT N'========== 2. ПРОВЕРКА ID ==========';
SELECT
    MIN(ClientID) AS [Минимальный ID],
    MAX(ClientID) AS [Максимальный ID],
    COUNT(DISTINCT ClientID) AS [Уникальных ID]
FROM dbo.Clients;
GO

PRINT N'========== 3. ПРОВЕРКА ДУБЛИКАТОВ ==========';
SELECT
    ClientCode,
    COUNT(*) AS [Количество]
FROM dbo.Clients
GROUP BY ClientCode
HAVING COUNT(*) > 1;
GO

PRINT N'========== 4. ПРОВЕРКА ПУСТЫХ ЗНАЧЕНИЙ ==========';
SELECT
    SUM(CASE WHEN ClientCode IS NULL THEN 1 ELSE 0 END) AS [Пустой код],
    SUM(CASE WHEN FullName IS NULL THEN 1 ELSE 0 END) AS [Пустое ФИО],
    SUM(CASE WHEN Phone IS NULL THEN 1 ELSE 0 END) AS [Пустой телефон],
    SUM(CASE WHEN Email IS NULL THEN 1 ELSE 0 END) AS [Пустой Email]
FROM dbo.Clients;
GO

PRINT N'========== 5. ПРОВЕРКА АКТИВНОСТИ ==========';
SELECT
    IsActive,
    COUNT(*) AS [Количество клиентов]
FROM dbo.Clients
GROUP BY IsActive;
GO

PRINT N'========== 6. ПРОВЕРКА ДАТ РЕГИСТРАЦИИ ==========';
SELECT
    MIN(RegistrationDate) AS [Первая регистрация],
    MAX(RegistrationDate) AS [Последняя регистрация]
FROM dbo.Clients;
GO

PRINT N'========== 7. ВСЕ ЗАПИСИ КЛИЕНТОВ ==========';
SELECT
    ClientID,
    ClientCode,
    FullName,
    Phone,
    Email,
    RegistrationDate,
    Notes,
    IsActive
FROM dbo.Clients
ORDER BY ClientID;
GO

PRINT N'========== 8. ПРОВЕРКА IDENTITY ==========';
SELECT
    name AS [Столбец],
    is_identity AS [Автоинкремент],
    IDENT_CURRENT('dbo.Clients') AS [Текущий ID]
FROM sys.columns
WHERE object_id = OBJECT_ID('dbo.Clients')
AND name = 'ClientID';
GO