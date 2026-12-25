USE TourismAgency;
GO

SELECT
    MIN(RegistrationDate) AS ПерваяРегистрация,
    MAX(RegistrationDate) AS ПоследняяРегистрация,
    COUNT(*) AS ВсегоЗаписей
FROM dbo.Clients;
GO