CREATE OR ALTER FUNCTION fn_GetTotalMaintenanceCost (@VehicleId INT)
RETURNS DECIMAL(10, 2)
AS
BEGIN
    DECLARE @TotalCost DECIMAL(10, 2);
    
    SELECT @TotalCost = SUM(cost)
    FROM Maintenance_Records
    WHERE vehicle_id = @VehicleId;
    
    RETURN ISNULL(@TotalCost, 0);
END;
GO

CREATE OR ALTER FUNCTION fn_GetTripsByDriverAndDate (
    @DriverId INT,
    @StartDate DATETIME,
    @EndDate DATETIME
)
RETURNS TABLE
AS
RETURN
(
    SELECT 
        id AS TripId, 
        route_id, 
        vehicle_id, 
        status_id,
        start_date, 
        end_date
    FROM Trips
    WHERE driver_id = @DriverId
      AND start_date >= @StartDate
      AND end_date <= @EndDate
);