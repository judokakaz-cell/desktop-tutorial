USE TourismAgency;
GO

-- Проверяем все уникальные ограничения
SELECT
    kc.name AS ConstraintName,
    c.name AS ColumnName
FROM sys.key_constraints kc
JOIN sys.index_columns ic
    ON kc.parent_object_id = ic.object_id
    AND kc.unique_index_id = ic.index_id
JOIN sys.columns c
    ON c.object_id = ic.object_id
    AND c.column_id = ic.column_id
WHERE kc.parent_object_id = OBJECT_ID('dbo.Destinations')
  AND kc.type = 'UQ'
ORDER BY kc.name, ic.key_ordinal;
GO