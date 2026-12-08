CREATE OR ALTER VIEW vw_ActiveVehicles AS
SELECT 
    v.id,
    v.license_plate,
    vt.name AS type_name,
    vs.name AS status_name,
    v.make,
    v.model
FROM Vehicles v
JOIN Vehicle_Types vt ON v.type_id = vt.id
JOIN Vehicle_Statuses vs ON v.status_id = vs.id
WHERE v.is_deleted = 0;
GO

CREATE OR ALTER VIEW vw_TripDetails AS
SELECT 
    t.id AS trip_id,
    c.company_name,
    d.first_name + ' ' + d.last_name AS driver_name,
    v.license_plate,
    ts.name AS trip_status,
    t.start_date,
    t.end_date
FROM Trips t
JOIN Clients c ON t.client_id = c.id
JOIN Drivers d ON t.driver_id = d.id
JOIN Vehicles v ON t.vehicle_id = v.id
JOIN Trip_Statuses ts ON t.status_id = ts.id;
GO

CREATE OR ALTER VIEW vw_DriverLicensesInfo AS
SELECT 
    d.id AS driver_id,
    d.first_name,
    d.last_name,
    dl.license_number,
    dl.categories,
    dl.expiry_date
FROM Drivers d
JOIN Driver_Licenses dl ON d.id = dl.driver_id
WHERE d.is_deleted = 0;
GO

CREATE OR ALTER PROCEDURE sp_GetTripsByClient
    @ClientId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * 
    FROM vw_TripDetails
    WHERE company_name = (SELECT company_name FROM Clients WHERE id = @ClientId);
END;
GO

CREATE OR ALTER PROCEDURE sp_AddClient
    @CompanyName NVARCHAR(100),
    @ContactPhone NVARCHAR(20),
    @CreatedBy INT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO Clients (company_name, contact_phone, last_modified_by, is_deleted)
    VALUES (@CompanyName, @ContactPhone, @CreatedBy, 0);
END;
GO

CREATE OR ALTER PROCEDURE sp_SoftDeleteVehicle
    @VehicleId INT,
    @ModifiedBy INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Vehicles
    SET is_deleted = 1,
        last_modified_by = @ModifiedBy
    WHERE id = @VehicleId;
END;
