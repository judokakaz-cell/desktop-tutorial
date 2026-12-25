БАЗА ДАННЫХ TOURISMAGENCY

В комплект включены исходные материалы пользователя:
- tourismagency.bak — резервная копия базы от 20.11.2026;
- 01_Create_TourismAgency.sql — схема 15 предметных таблиц;
- 02_BookingProcedure.sql — хранимая процедура оформления бронирования;
- TestData_SSIS.xlsx — исходная книга SSIS;
- Archive_SQL — ранее сохранённые SQL-запросы и проверки.

Приложение использует подключение:
Server=localhost,59474;Database=TourismAgency;Trusted_Connection=True;TrustServerCertificate=True;Encrypt=False;

ВАЖНО: приложение не восстанавливает и не перезаписывает базу автоматически.
Если база TourismAgency уже существует и содержит данные, оставьте её без изменений.
Если базы нет, восстановите tourismagency.bak через SSMS под именем TourismAgency.
Перед демонстрацией проверьте наличие процедуры dbo.usp_ОформитьБронированиеТура. Если её нет, выполните 02_BookingProcedure.sql в контексте базы TourismAgency.
