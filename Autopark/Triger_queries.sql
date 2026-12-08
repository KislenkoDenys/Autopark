CREATE OR ALTER TRIGGER trg_update_users_timestamp
ON Users
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Users
    SET last_modified_at = GETDATE()
    FROM Users u
    INNER JOIN inserted i ON u.id = i.id;
END;
GO

CREATE OR ALTER TRIGGER trg_update_vehicles_timestamp
ON Vehicles
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Vehicles
    SET last_modified_at = GETDATE()
    FROM Vehicles v
    INNER JOIN inserted i ON v.id = i.id;
END;
GO

CREATE OR ALTER TRIGGER trg_update_drivers_timestamp
ON Drivers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Drivers
    SET last_modified_at = GETDATE()
    FROM Drivers d
    INNER JOIN inserted i ON d.id = i.id;
END;
GO

CREATE OR ALTER TRIGGER trg_update_clients_timestamp
ON Clients
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Clients
    SET last_modified_at = GETDATE()
    FROM Clients c
    INNER JOIN inserted i ON c.id = i.id;
END;