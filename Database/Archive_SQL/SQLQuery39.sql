USE TourismAgency;
GO

UPDATE TourDepartures
SET Status = N'Закрыт'
WHERE DepartureID = 3;