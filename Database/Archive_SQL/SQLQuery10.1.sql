USE TourismAgency;
GO

SELECT
    OBJECT_NAME(ic.object_id) AS TableName,
    COL_NAME(ic.object_id, ic.column_id) AS ColumnName,
    ic.is_identity AS IsIdentity
FROM sys.identity_columns ic
WHERE OBJECT_NAME(ic.object_id) IN
('Tours', 'TourDepartures', 'Destinations');
GO