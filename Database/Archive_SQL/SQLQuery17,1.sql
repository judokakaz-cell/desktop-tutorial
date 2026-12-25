USE TourismAgency;
SELECT COUNT(*) AS TotalRows FROM Destinations;
SELECT DestinationID, Country, City
FROM Destinations
ORDER BY DestinationID;