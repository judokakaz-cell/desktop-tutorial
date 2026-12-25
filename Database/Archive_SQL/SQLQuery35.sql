USE TourismAgency;
GO

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN
(
    'Bookings',
    'TourDepartures',
    'Tours',
    'Clients',
    'Employees'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION;