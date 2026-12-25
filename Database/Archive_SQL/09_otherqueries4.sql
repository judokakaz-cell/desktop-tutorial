USE [TourismAgency];
GO

INSERT INTO dbo.TourOperators
    (RegistrationCode, OperatorName, Phone, Email, Website)
VALUES
    (N'TO-001', N'Мир путешествий', N'+7-900-111-22-33', N'world@example.com', N'https://example.com'),
    (N'TO-002', N'Море туров', N'+7-900-222-33-44', N'sea@example.com', N'https://example.org'),
    (N'TO-003', N'Планета отдыха', N'+7-900-333-44-55', N'planet@example.com', N'https://example.net');
GO

SELECT OperatorID, OperatorName, RegistrationCode
FROM dbo.TourOperators
ORDER BY OperatorID;
GO