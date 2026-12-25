USE [TourismAgency];
GO

INSERT INTO dbo.Clients
    (ClientCode, FullName, Phone, Email, Notes)
VALUES
    (N'CL-001', N'Елена Иванова', N'+7-900-111-00-01',
     N'elena@example.com', N'Постоянный клиент'),
    (N'CL-002', N'Дмитрий Кузнецов', N'+7-900-111-00-02',
     N'dmitry@example.com', N'Предпочитает пляжный отдых'),
    (N'CL-003', N'Ольга Васильева', N'+7-900-111-00-03',
     N'olga@example.com', N'Интересуется экскурсиями');
GO

SELECT ClientID, ClientCode, FullName
FROM dbo.Clients
ORDER BY ClientID;
GO