USE TourismAgency;
GO

SELECT
    b.DepartureID,
    b.TourID,
    b.Status AS DepartureStatus,
    t.IsActive AS TourIsActive,
    c.ClientID,
    c.IsActive AS ClientIsActive,
    e.EmployeeID,
    e.IsActive AS EmployeeIsActive
FROM TourDepartures b
JOIN Tours t ON b.TourID = t.TourID
CROSS JOIN Clients c
CROSS JOIN Employees e
WHERE b.DepartureID = 3
  AND c.ClientID = 1
  AND e.EmployeeID = 1;