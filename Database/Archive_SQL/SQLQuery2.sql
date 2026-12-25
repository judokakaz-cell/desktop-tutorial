USE tourismagency;
GO

SELECT
    TABLE_NAME AS [Таблица],
    COLUMN_NAME AS [Столбец],
    DATA_TYPE AS [Тип данных],
    IS_NULLABLE AS [Допускает NULL]
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN (
    'Bookings',
    'Tourists',
    'Payments',
    'Reviews',
    'Complaints',
    'BookingTourists',
    'BookingServices'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION;