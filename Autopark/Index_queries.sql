DROP INDEX IF EXISTS IX_Drivers_LastName ON Drivers;
DROP INDEX IF EXISTS IX_Drivers_Active ON Drivers;
GO

CREATE NONCLUSTERED INDEX IX_Drivers_LastName 
ON Drivers(last_name);
GO

CREATE NONCLUSTERED INDEX IX_Drivers_Active 
ON Drivers(last_name, first_name)
WHERE is_deleted = 0;
GO

CREATE NONCLUSTERED INDEX IX_Clients_Active 
ON Clients(company_name)
WHERE is_deleted = 0;