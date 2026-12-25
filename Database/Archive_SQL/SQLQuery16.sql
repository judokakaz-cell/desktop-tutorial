USE tourismagency;
GO

SELECT
    SCHEMA_NAME(schema_id) AS [Схема],
    name AS [Название процедуры],
    create_date AS [Дата создания],
    modify_date AS [Дата изменения]
FROM sys.procedures
WHERE is_ms_shipped = 0
ORDER BY name;
GO