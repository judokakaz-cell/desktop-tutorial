USE tourismagency;
GO

SELECT
    name AS [Ограничение],
    definition AS [Допустимые значения]
FROM sys.check_constraints
WHERE parent_object_id = OBJECT_ID('dbo.Complaints')
ORDER BY name;