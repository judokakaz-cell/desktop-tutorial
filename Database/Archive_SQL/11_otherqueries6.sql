USE [TourismAgency];
GO

INSERT INTO dbo.Destinations (Country, City, Region, Description)
VALUES
(N'Турция', N'Анталья', N'Средиземноморье', N'Пляжный отдых'),
(N'Египет', N'Хургада', N'Красное море', N'Отдых у моря'),
(N'Таиланд', N'Пхукет', N'Юг Таиланда', N'Островной отдых');
GO

SELECT * FROM dbo.Destinations;
GO