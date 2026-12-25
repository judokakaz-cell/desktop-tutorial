USE TourismAgency;
GO

-- 1. Структура таблицы и типы данных
SELECT
    c.column_id AS ColumnNumber,
    c.name AS ColumnName,
    TYPE_NAME(c.user_type_id) AS DataType,
    c.max_length AS MaxLengthBytes,
    c.is_nullable AS IsNullable,
    c.is_identity AS IsIdentity
FROM sys.columns c
WHERE c.object_id = OBJECT_ID('dbo.Clients')
ORDER BY c.column_id;

-- 2. Первичный ключ и ограничения
SELECT
    kc.name AS ConstraintName,
    kc.type_desc AS ConstraintType,
    c.name AS ColumnName
FROM sys.key_constraints kc
JOIN sys.index_columns ic
    ON kc.parent_object_id = ic.object_id
    AND kc.unique_index_id = ic.index_id
JOIN sys.columns c
    ON c.object_id = ic.object_id
    AND c.column_id = ic.column_id
WHERE kc.parent_object_id = OBJECT_ID('dbo.Clients');

-- 3. Количество записей
SELECT
    COUNT(*) AS TotalClients,
    MIN(ClientID) AS MinID,
    MAX(ClientID) AS MaxID
FROM dbo.Clients;

-- 4. Проверка дубликатов по ClientCode
SELECT ClientCode, COUNT(*) AS DuplicateCount
FROM dbo.Clients
GROUP BY ClientCode
HAVING COUNT(*) > 1;

-- 5. Проверка пустых обязательных значений
SELECT
    SUM(CASE WHEN FullName IS NULL OR FullName = '' THEN 1 ELSE 0 END) AS EmptyNames,
    SUM(CASE WHEN Phone IS NULL OR Phone = '' THEN 1 ELSE 0 END) AS EmptyPhones,
    SUM(CASE WHEN Email IS NULL OR Email = '' THEN 1 ELSE 0 END) AS EmptyEmails
FROM dbo.Clients;
GO