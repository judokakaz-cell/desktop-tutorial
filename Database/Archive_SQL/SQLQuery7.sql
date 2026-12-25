USE tourismagency;
GO

SELECT
    c.name AS [Столбец],
    c.is_identity AS [Автонумерация],
    dc.definition AS [Значение по умолчанию]
FROM sys.columns c
LEFT JOIN sys.default_constraints dc
    ON c.default_object_id = dc.object_id
WHERE c.object_id = OBJECT_ID('dbo.Bookings')
ORDER BY c.column_id;