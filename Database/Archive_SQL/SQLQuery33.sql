USE TourismAgency;
GO

SELECT
    OBJECT_NAME(parent_object_id) AS TableName,
    name AS ConstraintName,
    definition AS ConstraintDefinition
FROM sys.check_constraints
WHERE OBJECT_NAME(parent_object_id) IN
(
    'Bookings',
    'TourDepartures',
    'Tours'
);