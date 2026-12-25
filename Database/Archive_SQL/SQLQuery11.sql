USE tourismagency;
GO

SELECT
    name AS [Ограничение],
    definition AS [Полное правило]
FROM sys.check_constraints
WHERE parent_object_id = OBJECT_ID('dbo.Payments')
ORDER BY name;