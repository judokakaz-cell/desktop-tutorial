USE TourismAgency;
GO

SELECT
    TABLE_NAME = t.name,
    COLUMN_NAME = c.name,
    IS_NULLABLE = c.is_nullable,
    DEFAULT_VALUE = dc.definition
FROM sys.tables t
JOIN sys.columns c ON t.object_id = c.object_id
LEFT JOIN sys.default_constraints dc
    ON c.default_object_id = dc.object_id
WHERE t.name IN ('Tours', 'TourDepartures', 'Destinations')
ORDER BY t.name, c.column_id;
GO