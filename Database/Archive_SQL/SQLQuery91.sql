USE TourismAgency;
GO

SELECT
    COUNT(*) AS ВсегоКлиентов,
    COUNT(ClientCode) AS ЗаполненоКодов,
    COUNT(FullName) AS ЗаполненоИмен,
    COUNT(Phone) AS ЗаполненоТелефонов,
    COUNT(Email) AS ЗаполненоEmail
FROM dbo.Clients;
GO