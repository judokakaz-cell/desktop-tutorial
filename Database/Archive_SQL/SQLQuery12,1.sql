SELECT
    MAX(LEN(Region)) AS MaxRegion,
    MAX(LEN(Country)) AS MaxCountry,
    MAX(LEN(City)) AS MaxCity
FROM Destinations;