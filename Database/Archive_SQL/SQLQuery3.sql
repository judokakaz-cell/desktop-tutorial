USE tourismagency;
GO

SELECT
    TABLE_NAME AS [Таблица],
    COLUMN_NAME AS [Столбец],
    DATA_TYPE AS [Тип]
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN (
    'Clients',
    'Employees',
    'TourDepartures',
    'Tourists',
    'AdditionalServices',
    'Payments',
    'Reviews',
    'Complaints'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION;