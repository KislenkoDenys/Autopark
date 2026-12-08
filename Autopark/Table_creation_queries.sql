CREATE TABLE Roles (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(50) NOT NULL
);

CREATE TABLE Vehicle_Types (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(50) NOT NULL
);

CREATE TABLE Vehicle_Statuses (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(50) NOT NULL
);

CREATE TABLE Mechanics (
    id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    specialty NVARCHAR(100)
);

CREATE TABLE Locations (
    id INT IDENTITY(1,1) PRIMARY KEY,
    address NVARCHAR(255) NOT NULL,
    city NVARCHAR(100) NOT NULL
);

CREATE TABLE Trip_Statuses (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(50) NOT NULL
);

CREATE TABLE Users (
    id INT IDENTITY(1,1) PRIMARY KEY,
    username NVARCHAR(50) NOT NULL UNIQUE,
    role_id INT REFERENCES Roles(id),
    last_modified_at DATETIME DEFAULT GETDATE(),
    last_modified_by INT, 
    is_deleted BIT DEFAULT 0 -- 0 це false, 1 це true
);
ALTER TABLE Users ADD CONSTRAINT fk_users_modified_by FOREIGN KEY (last_modified_by) REFERENCES Users(id);

CREATE TABLE Clients (
    id INT IDENTITY(1,1) PRIMARY KEY,
    company_name NVARCHAR(100) NOT NULL,
    contact_phone NVARCHAR(20),
    last_modified_at DATETIME DEFAULT GETDATE(),
    last_modified_by INT REFERENCES Users(id),
    is_deleted BIT DEFAULT 0
);

CREATE TABLE Drivers (
    id INT IDENTITY(1,1) PRIMARY KEY,
    first_name NVARCHAR(50) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    phone NVARCHAR(20),
    last_modified_at DATETIME DEFAULT GETDATE(),
    last_modified_by INT REFERENCES Users(id),
    is_deleted BIT DEFAULT 0
);

CREATE TABLE Vehicles (
    id INT IDENTITY(1,1) PRIMARY KEY,
    license_plate NVARCHAR(20) NOT NULL UNIQUE,
    type_id INT REFERENCES Vehicle_Types(id),
    status_id INT REFERENCES Vehicle_Statuses(id),
    make NVARCHAR(50),
    model NVARCHAR(50),
    year INT,
    last_modified_at DATETIME DEFAULT GETDATE(),
    last_modified_by INT REFERENCES Users(id),
    is_deleted BIT DEFAULT 0
);

CREATE TABLE Driver_Licenses (
    id INT IDENTITY(1,1) PRIMARY KEY,
    driver_id INT REFERENCES Drivers(id),
    license_number NVARCHAR(50) NOT NULL,
    categories NVARCHAR(20),
    expiry_date DATE
);

CREATE TABLE Routes (
    id INT IDENTITY(1,1) PRIMARY KEY,
    start_location_id INT REFERENCES Locations(id),
    end_location_id INT REFERENCES Locations(id),
    distance_km DECIMAL(10, 2)
);

CREATE TABLE Trips (
    id INT IDENTITY(1,1) PRIMARY KEY,
    route_id INT REFERENCES Routes(id),
    vehicle_id INT REFERENCES Vehicles(id),
    driver_id INT REFERENCES Drivers(id),
    client_id INT REFERENCES Clients(id),
    status_id INT REFERENCES Trip_Statuses(id),
    start_date DATETIME,
    end_date DATETIME
);

CREATE TABLE Fuel_Logs (
    id INT IDENTITY(1,1) PRIMARY KEY,
    vehicle_id INT REFERENCES Vehicles(id),
    driver_id INT REFERENCES Drivers(id),
    liters DECIMAL(10, 2),
    cost DECIMAL(10, 2),
    date DATETIME DEFAULT GETDATE()
);

CREATE TABLE Maintenance_Records (
    id INT IDENTITY(1,1) PRIMARY KEY,
    vehicle_id INT REFERENCES Vehicles(id),
    mechanic_id INT REFERENCES Mechanics(id),
    description NVARCHAR(MAX),
    cost DECIMAL(10, 2),
    date DATETIME DEFAULT GETDATE()
);