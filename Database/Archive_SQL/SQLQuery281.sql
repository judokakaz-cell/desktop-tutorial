USE TourismAgency;
GO

-- Увеличиваем длину телефона
ALTER TABLE dbo.Clients
ALTER COLUMN Phone NVARCHAR(255) NOT NULL;
GO

-- Проверяем длину Email и Phone
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Clients'
AND COLUMN_NAME IN ('Email', 'Phone');
GO