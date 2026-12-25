USE tourismagency;
GO

INSERT INTO dbo.Tourists
    (FullName, BirthDate, Citizenship)
VALUES
    (N'Александр Смирнов', '1990-05-14', N'Казахстан'),
    (N'Екатерина Орлова', '1995-09-22', N'Россия'),
    (N'Максим Волков', '1988-12-03', N'Казахстан');
GO

SELECT * FROM dbo.Tourists;