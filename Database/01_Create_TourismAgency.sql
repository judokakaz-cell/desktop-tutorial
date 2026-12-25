

/****** Объект:  Table [dbo].[AdditionalServices]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[AdditionalServices](
	[ServiceID] [int] IDENTITY(1,1) NOT NULL,
	[ServiceName] [nvarchar](150) NOT NULL,
	[Category] [nvarchar](100) NULL,
	[Unit] [nvarchar](30) NULL,
	[BasePrice] [decimal](12, 2) NOT NULL,
	[IsActive] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ServiceID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[ServiceName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[Bookings]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Bookings](
	[BookingID] [int] IDENTITY(1,1) NOT NULL,
	[BookingNumber] [nvarchar](30) NOT NULL,
	[BookingDate] [date] NOT NULL,
	[ClientID] [int] NOT NULL,
	[DepartureID] [int] NOT NULL,
	[EmployeeID] [int] NOT NULL,
	[TouristCount] [int] NOT NULL,
	[Discount] [decimal](5, 2) NOT NULL,
	[TourCost] [decimal](12, 2) NOT NULL,
	[Status] [nvarchar](30) NOT NULL,
	[Comments] [nvarchar](500) NULL,
PRIMARY KEY CLUSTERED 
(
	[BookingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[BookingNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[BookingServices]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[BookingServices](
	[BookingServiceID] [int] IDENTITY(1,1) NOT NULL,
	[BookingID] [int] NOT NULL,
	[ServiceID] [int] NOT NULL,
	[Quantity] [int] NOT NULL,
	[UnitPrice] [decimal](12, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[BookingServiceID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[BookingID] ASC,
	[ServiceID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[BookingTourists]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[BookingTourists](
	[BookingID] [int] NOT NULL,
	[TouristID] [int] NOT NULL,
	[IsPrimaryTourist] [bit] NOT NULL,
	[VisaRequired] [bit] NOT NULL,
	[DocumentStatus] [nvarchar](30) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[BookingID] ASC,
	[TouristID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[Clients]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Clients](
	[ClientID] [int] IDENTITY(1,1) NOT NULL,
	[ClientCode] [nvarchar](20) NOT NULL,
	[FullName] [nvarchar](150) NOT NULL,
	[Phone] [nvarchar](30) NOT NULL,
	[Email] [nvarchar](100) NULL,
	[RegistrationDate] [date] NOT NULL,
	[Notes] [nvarchar](500) NULL,
	[IsActive] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ClientID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[ClientCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[Complaints]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Complaints](
	[ComplaintID] [int] IDENTITY(1,1) NOT NULL,
	[BookingID] [int] NOT NULL,
	[ComplaintDate] [date] NOT NULL,
	[Category] [nvarchar](100) NOT NULL,
	[Description] [nvarchar](1000) NOT NULL,
	[Severity] [nvarchar](30) NOT NULL,
	[ResponsibleEmployeeID] [int] NOT NULL,
	[ResolutionDeadline] [date] NOT NULL,
	[ClosureDate] [date] NULL,
	[Status] [nvarchar](30) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ComplaintID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[Destinations]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Destinations](
	[DestinationID] [int] IDENTITY(1,1) NOT NULL,
	[Country] [nvarchar](100) NOT NULL,
	[City] [nvarchar](100) NOT NULL,
	[Region] [nvarchar](100) NULL,
	[Description] [nvarchar](500) NULL,
PRIMARY KEY CLUSTERED 
(
	[DestinationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Destinations] UNIQUE NONCLUSTERED 
(
	[Country] ASC,
	[City] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[Employees]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Employees](
	[EmployeeID] [int] IDENTITY(1,1) NOT NULL,
	[PersonnelNumber] [nvarchar](20) NOT NULL,
	[FullName] [nvarchar](150) NOT NULL,
	[PositionName] [nvarchar](100) NOT NULL,
	[Phone] [nvarchar](30) NULL,
	[Email] [nvarchar](100) NULL,
	[HireDate] [date] NULL,
	[IsActive] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[EmployeeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[PersonnelNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[Hotels]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Hotels](
	[HotelID] [int] IDENTITY(1,1) NOT NULL,
	[DestinationID] [int] NOT NULL,
	[HotelName] [nvarchar](150) NOT NULL,
	[Stars] [int] NOT NULL,
	[Address] [nvarchar](250) NULL,
	[MealPlan] [nvarchar](100) NULL,
	[Description] [nvarchar](500) NULL,
	[IsActive] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[HotelID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Hotels] UNIQUE NONCLUSTERED 
(
	[DestinationID] ASC,
	[HotelName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[Payments]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Payments](
	[PaymentID] [int] IDENTITY(1,1) NOT NULL,
	[BookingID] [int] NOT NULL,
	[PaymentDate] [date] NOT NULL,
	[Amount] [decimal](12, 2) NOT NULL,
	[PaymentMethod] [nvarchar](30) NOT NULL,
	[Status] [nvarchar](30) NOT NULL,
	[DocumentNumber] [nvarchar](100) NULL,
	[Comments] [nvarchar](500) NULL,
PRIMARY KEY CLUSTERED 
(
	[PaymentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[Reviews]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Reviews](
	[ReviewID] [int] IDENTITY(1,1) NOT NULL,
	[BookingID] [int] NOT NULL,
	[ReviewDate] [date] NOT NULL,
	[Rating] [int] NOT NULL,
	[Recommends] [bit] NOT NULL,
	[Comments] [nvarchar](1000) NULL,
PRIMARY KEY CLUSTERED 
(
	[ReviewID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[BookingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[TourDepartures]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[TourDepartures](
	[DepartureID] [int] IDENTITY(1,1) NOT NULL,
	[TourID] [int] NOT NULL,
	[StartDate] [date] NOT NULL,
	[EndDate] [date] NOT NULL,
	[DepartureCity] [nvarchar](100) NOT NULL,
	[Capacity] [int] NOT NULL,
	[PricePerPerson] [decimal](12, 2) NOT NULL,
	[Status] [nvarchar](30) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[DepartureID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[TourID] ASC,
	[StartDate] ASC,
	[DepartureCity] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[Tourists]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Tourists](
	[TouristID] [int] IDENTITY(1,1) NOT NULL,
	[FullName] [nvarchar](150) NOT NULL,
	[BirthDate] [date] NOT NULL,
	[Citizenship] [nvarchar](100) NULL,
	[DocumentNumber] [nvarchar](50) NULL,
	[DocumentExpiry] [date] NULL,
	[Phone] [nvarchar](30) NULL,
	[Email] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[TouristID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[TourOperators]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[TourOperators](
	[OperatorID] [int] IDENTITY(1,1) NOT NULL,
	[RegistrationCode] [nvarchar](30) NOT NULL,
	[OperatorName] [nvarchar](150) NOT NULL,
	[Phone] [nvarchar](30) NULL,
	[Email] [nvarchar](100) NULL,
	[Website] [nvarchar](200) NULL,
	[IsActive] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[OperatorID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[RegistrationCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Объект:  Table [dbo].[Tours]    Дата создания скрипта: 20.11.2026 17:50:17 ******/ 
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Tours](
	[TourID] [int] IDENTITY(1,1) NOT NULL,
	[OperatorID] [int] NOT NULL,
	[DestinationID] [int] NOT NULL,
	[HotelID] [int] NOT NULL,
	[TourName] [nvarchar](150) NOT NULL,
	[HolidayType] [nvarchar](100) NULL,
	[Transport] [nvarchar](100) NULL,
	[DurationDays] [int] NOT NULL,
	[BasePrice] [decimal](12, 2) NOT NULL,
	[Description] [nvarchar](1000) NULL,
	[IsActive] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[TourID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[AdditionalServices] ADD  DEFAULT ((0)) FOR [BasePrice]
GO

ALTER TABLE [dbo].[AdditionalServices] ADD  DEFAULT ((1)) FOR [IsActive]
GO

ALTER TABLE [dbo].[Bookings] ADD  DEFAULT (getdate()) FOR [BookingDate]
GO

ALTER TABLE [dbo].[Bookings] ADD  DEFAULT ((0)) FOR [Discount]
GO

ALTER TABLE [dbo].[Bookings] ADD  DEFAULT (N'Новая') FOR [Status]
GO

ALTER TABLE [dbo].[BookingTourists] ADD  DEFAULT ((0)) FOR [IsPrimaryTourist]
GO

ALTER TABLE [dbo].[BookingTourists] ADD  DEFAULT ((0)) FOR [VisaRequired]
GO

ALTER TABLE [dbo].[BookingTourists] ADD  DEFAULT (N'Не проверены') FOR [DocumentStatus]
GO

ALTER TABLE [dbo].[Clients] ADD  DEFAULT (getdate()) FOR [RegistrationDate]
GO

ALTER TABLE [dbo].[Clients] ADD  DEFAULT ((1)) FOR [IsActive]
GO

ALTER TABLE [dbo].[Complaints] ADD  DEFAULT (getdate()) FOR [ComplaintDate]
GO

ALTER TABLE [dbo].[Complaints] ADD  DEFAULT (N'Открыта') FOR [Status]
GO

ALTER TABLE [dbo].[Employees] ADD  DEFAULT ((1)) FOR [IsActive]
GO

ALTER TABLE [dbo].[Hotels] ADD  DEFAULT ((1)) FOR [IsActive]
GO

ALTER TABLE [dbo].[Payments] ADD  DEFAULT (getdate()) FOR [PaymentDate]
GO

ALTER TABLE [dbo].[Payments] ADD  DEFAULT (N'Проведен') FOR [Status]
GO

ALTER TABLE [dbo].[Reviews] ADD  DEFAULT (getdate()) FOR [ReviewDate]
GO

ALTER TABLE [dbo].[Reviews] ADD  DEFAULT ((0)) FOR [Recommends]
GO

ALTER TABLE [dbo].[TourDepartures] ADD  DEFAULT (N'Открыт') FOR [Status]
GO

ALTER TABLE [dbo].[TourOperators] ADD  DEFAULT ((1)) FOR [IsActive]
GO

ALTER TABLE [dbo].[Tours] ADD  DEFAULT ((1)) FOR [IsActive]
GO

ALTER TABLE [dbo].[Bookings]  WITH CHECK ADD FOREIGN KEY([ClientID])
REFERENCES [dbo].[Clients] ([ClientID])
GO

ALTER TABLE [dbo].[Bookings]  WITH CHECK ADD FOREIGN KEY([DepartureID])
REFERENCES [dbo].[TourDepartures] ([DepartureID])
GO

ALTER TABLE [dbo].[Bookings]  WITH CHECK ADD FOREIGN KEY([EmployeeID])
REFERENCES [dbo].[Employees] ([EmployeeID])
GO

ALTER TABLE [dbo].[BookingServices]  WITH CHECK ADD FOREIGN KEY([BookingID])
REFERENCES [dbo].[Bookings] ([BookingID])
GO

ALTER TABLE [dbo].[BookingServices]  WITH CHECK ADD FOREIGN KEY([ServiceID])
REFERENCES [dbo].[AdditionalServices] ([ServiceID])
GO

ALTER TABLE [dbo].[BookingTourists]  WITH CHECK ADD FOREIGN KEY([BookingID])
REFERENCES [dbo].[Bookings] ([BookingID])
GO

ALTER TABLE [dbo].[BookingTourists]  WITH CHECK ADD FOREIGN KEY([TouristID])
REFERENCES [dbo].[Tourists] ([TouristID])
GO

ALTER TABLE [dbo].[Complaints]  WITH CHECK ADD FOREIGN KEY([BookingID])
REFERENCES [dbo].[Bookings] ([BookingID])
GO

ALTER TABLE [dbo].[Complaints]  WITH CHECK ADD FOREIGN KEY([ResponsibleEmployeeID])
REFERENCES [dbo].[Employees] ([EmployeeID])
GO

ALTER TABLE [dbo].[Hotels]  WITH CHECK ADD FOREIGN KEY([DestinationID])
REFERENCES [dbo].[Destinations] ([DestinationID])
GO

ALTER TABLE [dbo].[Payments]  WITH CHECK ADD FOREIGN KEY([BookingID])
REFERENCES [dbo].[Bookings] ([BookingID])
GO

ALTER TABLE [dbo].[Reviews]  WITH CHECK ADD FOREIGN KEY([BookingID])
REFERENCES [dbo].[Bookings] ([BookingID])
GO

ALTER TABLE [dbo].[TourDepartures]  WITH CHECK ADD FOREIGN KEY([TourID])
REFERENCES [dbo].[Tours] ([TourID])
GO

ALTER TABLE [dbo].[Tours]  WITH CHECK ADD FOREIGN KEY([DestinationID])
REFERENCES [dbo].[Destinations] ([DestinationID])
GO

ALTER TABLE [dbo].[Tours]  WITH CHECK ADD FOREIGN KEY([HotelID])
REFERENCES [dbo].[Hotels] ([HotelID])
GO

ALTER TABLE [dbo].[Tours]  WITH CHECK ADD FOREIGN KEY([OperatorID])
REFERENCES [dbo].[TourOperators] ([OperatorID])
GO

ALTER TABLE [dbo].[AdditionalServices]  WITH CHECK ADD CHECK  (([BasePrice]>=(0)))
GO

ALTER TABLE [dbo].[Bookings]  WITH CHECK ADD CHECK  (([Discount]>=(0) AND [Discount]<=(50)))
GO

ALTER TABLE [dbo].[Bookings]  WITH CHECK ADD CHECK  (([TourCost]>(0)))
GO

ALTER TABLE [dbo].[Bookings]  WITH CHECK ADD CHECK  (([TouristCount]>(0)))
GO

ALTER TABLE [dbo].[BookingServices]  WITH CHECK ADD CHECK  (([Quantity]>(0)))
GO

ALTER TABLE [dbo].[BookingServices]  WITH CHECK ADD CHECK  (([UnitPrice]>=(0)))
GO

ALTER TABLE [dbo].[BookingTourists]  WITH CHECK ADD CHECK  (([DocumentStatus]=N'Проблема' OR [DocumentStatus]=N'В порядке' OR [DocumentStatus]=N'Не проверены'))
GO

ALTER TABLE [dbo].[Complaints]  WITH CHECK ADD CHECK  (([Severity]=N'Высокая' OR [Severity]=N'Средняя' OR [Severity]=N'Низкая'))
GO

ALTER TABLE [dbo].[Complaints]  WITH CHECK ADD CHECK  (([Status]=N'Закрыта' OR [Status]=N'В работе' OR [Status]=N'Открыта'))
GO

ALTER TABLE [dbo].[Complaints]  WITH CHECK ADD CHECK  (([ResolutionDeadline]>=[ComplaintDate]))
GO

ALTER TABLE [dbo].[Complaints]  WITH CHECK ADD CHECK  (([ClosureDate] IS NULL OR [ClosureDate]>=[ComplaintDate]))
GO

ALTER TABLE [dbo].[Hotels]  WITH CHECK ADD CHECK  (([Stars]>=(1) AND [Stars]<=(5)))
GO

ALTER TABLE [dbo].[Payments]  WITH CHECK ADD CHECK  (([Amount]>(0)))
GO

ALTER TABLE [dbo].[Payments]  WITH CHECK ADD CHECK  (([PaymentMethod]=N'Перевод' OR [PaymentMethod]=N'Карта' OR [PaymentMethod]=N'Наличные'))
GO

ALTER TABLE [dbo].[Payments]  WITH CHECK ADD CHECK  (([Status]=N'Ошибочный' OR [Status]=N'Отменен' OR [Status]=N'Ожидает' OR [Status]=N'Проведен'))
GO

ALTER TABLE [dbo].[Reviews]  WITH CHECK ADD CHECK  (([Rating]>=(1) AND [Rating]<=(5)))
GO

ALTER TABLE [dbo].[TourDepartures]  WITH CHECK ADD CHECK  (([Capacity]>(0)))
GO

ALTER TABLE [dbo].[TourDepartures]  WITH CHECK ADD CHECK  (([PricePerPerson]>(0)))
GO

ALTER TABLE [dbo].[TourDepartures]  WITH CHECK ADD CHECK  (([StartDate]<[EndDate]))
GO

ALTER TABLE [dbo].[Tours]  WITH CHECK ADD CHECK  (([BasePrice]>(0)))
GO

ALTER TABLE [dbo].[Tours]  WITH CHECK ADD CHECK  (([DurationDays]>(0)))
GO


