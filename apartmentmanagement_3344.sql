SELECT VERSION();
SHOW DATABASES;
USE ApartmentManagement;
SHOW TABLES;
CREATE DATABASE IF NOT EXISTS ApartmentManagement;
USE ApartmentManagement;
CREATE TABLE Building (
    Building_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(120) NOT NULL,
    Address VARCHAR(255) NOT NULL,
    Floors INT,
    Status ENUM('Active','Inactive','Under Maintenance')
        NOT NULL DEFAULT 'Active',
    CHECK (Floors IS NULL OR Floors > 0)
);
USE ApartmentManagement;
CREATE TABLE Owner (
    Owner_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(120) NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(120),
    Address VARCHAR(255)
);
CREATE TABLE Apartment (
    Apartment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Building_ID INT NOT NULL,
    Owner_ID INT NOT NULL,
    Number VARCHAR(20) NOT NULL,
    Floor INT,
    Type VARCHAR(50),
    Area DECIMAL(10,2),
    Status ENUM('Available','Occupied','Under Maintenance','Inactive')
        NOT NULL DEFAULT 'Available',
    UNIQUE (Building_ID, Number),
    CHECK (Area IS NULL OR Area > 0),
    FOREIGN KEY (Building_ID) REFERENCES Building(Building_ID),
    FOREIGN KEY (Owner_ID) REFERENCES Owner(Owner_ID)
);
CREATE TABLE Tenant (
    Tenant_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(120) NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(120),
    DOB DATE
);
CREATE TABLE Lease (
    Lease_ID INT AUTO_INCREMENT PRIMARY KEY,
    Tenant_ID INT NOT NULL,
    Apartment_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    Rent DECIMAL(10,2) NOT NULL,
    Deposit DECIMAL(10,2) NOT NULL DEFAULT 0,
    Status ENUM('Pending','Active','Expired','Terminated') NOT NULL,
    CHECK (End_Date >= Start_Date),
    CHECK (Rent > 0),
    CHECK (Deposit >= 0),
    FOREIGN KEY (Tenant_ID) REFERENCES Tenant(Tenant_ID),
    FOREIGN KEY (Apartment_ID) REFERENCES Apartment(Apartment_ID)
);
CREATE TABLE Payment (
    Payment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Lease_ID INT NOT NULL,
    Payment_Date DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Type VARCHAR(40) NOT NULL,
    Status ENUM('Pending','Paid','Failed','Refunded')
        NOT NULL DEFAULT 'Pending',
    CHECK (Amount > 0),
    FOREIGN KEY (Lease_ID) REFERENCES Lease(Lease_ID)
);
CREATE TABLE MaintenanceStaff (
    Staff_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(120) NOT NULL,
    Phone VARCHAR(20),
    Role VARCHAR(80) NOT NULL,
    Status ENUM('Active','Inactive') NOT NULL DEFAULT 'Active'
);
CREATE TABLE MaintenanceRequest (
    Request_ID INT AUTO_INCREMENT PRIMARY KEY,
    Tenant_ID INT NOT NULL,
    Staff_ID INT NULL,
    Request_Date DATE NOT NULL,
    Description TEXT NOT NULL,
    Priority ENUM('Low','Medium','High','Emergency') NOT NULL,
    Status ENUM('Open','Assigned','In Progress','Resolved','Closed')
        NOT NULL DEFAULT 'Open',
    FOREIGN KEY (Tenant_ID) REFERENCES Tenant(Tenant_ID),
    FOREIGN KEY (Staff_ID) REFERENCES MaintenanceStaff(Staff_ID)
);
CREATE TABLE ParkingSpace (
    Parking_ID INT AUTO_INCREMENT PRIMARY KEY,
    Number VARCHAR(20) NOT NULL UNIQUE,
    Location VARCHAR(120),
    Type VARCHAR(40),
    Status ENUM('Available','Occupied','Inactive')
        NOT NULL DEFAULT 'Available'
);
CREATE TABLE Vehicle (
    Vehicle_ID INT AUTO_INCREMENT PRIMARY KEY,
    Tenant_ID INT NOT NULL,
    Registration_No VARCHAR(30) NOT NULL UNIQUE,
    Type VARCHAR(40),
    Make VARCHAR(60),
    Model VARCHAR(60),
    FOREIGN KEY (Tenant_ID) REFERENCES Tenant(Tenant_ID)
);
CREATE TABLE Amenity (
    Amenity_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(120) NOT NULL,
    Location VARCHAR(120),
    Capacity INT,
    Status ENUM('Available','Unavailable','Under Maintenance')
        NOT NULL DEFAULT 'Available',
    CHECK (Capacity IS NULL OR Capacity > 0)
);
CREATE TABLE AmenityBooking (
    Booking_ID INT AUTO_INCREMENT PRIMARY KEY,
    Tenant_ID INT NOT NULL,
    Amenity_ID INT NOT NULL,
    Booking_Date DATE NOT NULL,
    Start_Time TIME NOT NULL,
    End_Time TIME NOT NULL,
    Status ENUM('Pending','Confirmed','Cancelled')
        NOT NULL DEFAULT 'Pending',
    CHECK (End_Time > Start_Time),
    FOREIGN KEY (Tenant_ID) REFERENCES Tenant(Tenant_ID),
    FOREIGN KEY (Amenity_ID) REFERENCES Amenity(Amenity_ID)
);
CREATE TABLE Visitor (
    Visitor_ID INT AUTO_INCREMENT PRIMARY KEY,
    Tenant_ID INT NOT NULL,
    Name VARCHAR(120) NOT NULL,
    Phone VARCHAR(20),
    Visit_Date DATE NOT NULL,
    Purpose VARCHAR(255),
    Entry_Time TIME NOT NULL,
    Exit_Time TIME,
    CHECK (Exit_Time IS NULL OR Exit_Time > Entry_Time),
    FOREIGN KEY (Tenant_ID) REFERENCES Tenant(Tenant_ID)
);

SHOW TABLES;

DESCRIBE Lease;
DESCRIBE Payment;
DESCRIBE MaintenanceStaff;
USE ApartmentManagement;

-- =========================================
-- 7.2 INSERT SAMPLE DATA
-- =========================================

INSERT INTO Building (Building_ID, Name, Address, Floors, Status) VALUES
(1,'Palm Grove Towers','Sector 43, Chandigarh',12,'Active'),
(2,'Cedar Heights','Sector 62, Mohali',8,'Active');


INSERT INTO Owner (Owner_ID, Name, Phone, Email, Address) VALUES
(1,'Rajesh Kapoor','+91-9814011223',
 'rajesh.kapoor@gmail.com','House 114, Sector 9, Chandigarh'),
(2,'Meenakshi Sethi','+91-9815022334',
 'meenakshi.sethi@yahoo.com','House 42, Phase 7, Mohali');


INSERT INTO Apartment
(Apartment_ID, Building_ID, Owner_ID, Number, Floor, Type, Area, Status)
VALUES
(1,1,1,'A-301',3,'3BHK',1650.00,'Occupied'),
(2,1,1,'A-502',5,'2BHK',1200.00,'Occupied'),
(3,2,2,'B-204',2,'2BHK',1150.00,'Available');


INSERT INTO Tenant (Tenant_ID, Name, Phone, Email, DOB) VALUES
(1,'Aryan Bansal','+91-9876511101',
 'aryan.bansal@outlook.com','1995-04-18'),
(2,'Neha Chawla','+91-9876522202',
 'neha.chawla@gmail.com','1997-09-22'),
(3,'Vikram Gill','+91-9876533303',
 'vikram.gill@gmail.com','1992-12-05');


INSERT INTO Lease
(Lease_ID, Tenant_ID, Apartment_ID, Start_Date, End_Date, Rent, Deposit, Status)
VALUES
(1,1,1,'2026-01-01','2026-12-31',32000.00,64000.00,'Active'),
(2,2,2,'2026-03-01','2027-02-28',24000.00,48000.00,'Active'),
(3,3,3,'2025-01-01','2025-12-31',22000.00,44000.00,'Expired');


INSERT INTO Payment
(Payment_ID, Lease_ID, Payment_Date, Amount, Type, Status)
VALUES
(1,1,'2026-01-01',64000.00,'Security Deposit','Paid'),
(2,1,'2026-11-02',32000.00,'Monthly Rent','Paid'),
(3,2,'2026-11-04',24000.00,'Monthly Rent','Paid'),
(4,2,'2026-11-15',2500.00,'Maintenance Fee','Pending');


INSERT INTO MaintenanceStaff
(Staff_ID, Name, Phone, Role, Status)
VALUES
(1,'Harpreet Singh','+91-9811100011','Plumber','Active'),
(2,'Suresh Kumar','+91-9811100022','Electrician','Active');


INSERT INTO MaintenanceRequest
(Request_ID, Tenant_ID, Staff_ID, Request_Date, Description, Priority, Status)
VALUES
(1,1,1,'2026-11-05','Kitchen sink pipe leakage','High','Resolved'),
(2,2,2,'2026-11-10','Living room ceiling fan regulator fault',
 'Medium','In Progress'),
(3,1,NULL,'2026-11-16','Balcony sliding door lock jammed','Low','Open');


INSERT INTO ParkingSpace
(Parking_ID, Number, Location, Type, Status)
VALUES
(1,'P-B1-01','Basement 1 - Wing A','Covered Car','Occupied'),
(2,'P-B1-02','Basement 1 - Wing A','Covered Car','Occupied'),
(3,'P-G-05','Ground Visitor Bay','Open Two-Wheeler','Available');


INSERT INTO Vehicle
(Vehicle_ID, Tenant_ID, Registration_No, Type, Make, Model)
VALUES
(1,1,'CH01AB4521','SUV','Hyundai','Creta'),
(2,2,'PB65CD8890','Hatchback','Maruti','Baleno'),
(3,1,'CH01XY1100','Scooter','Honda','Activa');


INSERT INTO Amenity
(Amenity_ID, Name, Location, Capacity, Status)
VALUES
(1,'Clubhouse','Palm Grove - Ground Floor',60,'Available'),
(2,'Swimming Pool','Palm Grove - Podium',25,'Available'),
(3,'Gymnasium','Cedar Heights - Block B',20,'Available');


INSERT INTO AmenityBooking
(Booking_ID, Tenant_ID, Amenity_ID, Booking_Date, Start_Time, End_Time, Status)
VALUES
(1,1,1,'2026-11-20','18:00:00','21:00:00','Confirmed'),
(2,2,2,'2026-11-21','07:00:00','08:00:00','Confirmed'),
(3,1,3,'2026-11-22','06:00:00','07:00:00','Pending');


INSERT INTO Visitor
(Visitor_ID, Tenant_ID, Name, Phone, Visit_Date, Purpose, Entry_Time, Exit_Time)
VALUES
(1,1,'Rohit Verma','+91-9000000001','2026-11-18',
 'Family visit','11:00:00','13:30:00'),
(2,2,'Simran Kaur','+91-9000000002','2026-11-19',
 'Courier delivery','15:10:00','15:25:00'),
(3,3,'Amit Joshi','+91-9000000003','2026-11-19',
 'Personal visit','17:00:00',NULL);


-- VIEW INSERTED DATA

SHOW TABLES;

SELECT * FROM Building;
SELECT * FROM Owner;
SELECT * FROM Apartment;
SELECT * FROM Tenant;
SELECT * FROM Lease;
SELECT * FROM Payment;
SELECT * FROM MaintenanceStaff;
SELECT * FROM MaintenanceRequest;
SELECT * FROM ParkingSpace;
SELECT * FROM Vehicle;
SELECT * FROM Amenity;
SELECT * FROM AmenityBooking;
SELECT * FROM Visitor;


-- =========================================
-- 7.3 SQL QUERIES
-- =========================================


-- Q1: Row counts across all 13 tables

SELECT 'Building' AS Table_Name, COUNT(*) AS Total_Rows
FROM Building

UNION ALL SELECT 'Owner', COUNT(*) FROM Owner
UNION ALL SELECT 'Apartment', COUNT(*) FROM Apartment
UNION ALL SELECT 'Tenant', COUNT(*) FROM Tenant
UNION ALL SELECT 'Lease', COUNT(*) FROM Lease
UNION ALL SELECT 'Payment', COUNT(*) FROM Payment
UNION ALL SELECT 'MaintenanceStaff', COUNT(*) FROM MaintenanceStaff
UNION ALL SELECT 'MaintenanceRequest', COUNT(*) FROM MaintenanceRequest
UNION ALL SELECT 'ParkingSpace', COUNT(*) FROM ParkingSpace
UNION ALL SELECT 'Vehicle', COUNT(*) FROM Vehicle
UNION ALL SELECT 'Amenity', COUNT(*) FROM Amenity
UNION ALL SELECT 'AmenityBooking', COUNT(*) FROM AmenityBooking
UNION ALL SELECT 'Visitor', COUNT(*) FROM Visitor;


-- Q2: Apartments with Building and Owner

SELECT
    a.Apartment_ID,
    b.Name AS Building,
    a.Number AS Flat_No,
    a.Type,
    a.Area,
    o.Name AS Owner_Name,
    a.Status
FROM Apartment a
JOIN Building b
    ON a.Building_ID = b.Building_ID
JOIN Owner o
    ON a.Owner_ID = o.Owner_ID;


-- Q3: Active leases with lease duration

SELECT
    l.Lease_ID,
    t.Name AS Tenant,
    b.Name AS Building,
    a.Number AS Flat_No,
    l.Start_Date,
    l.End_Date,
    DATEDIFF(l.End_Date, l.Start_Date) AS Days,
    l.Rent
FROM Lease l
JOIN Tenant t
    ON l.Tenant_ID = t.Tenant_ID
JOIN Apartment a
    ON l.Apartment_ID = a.Apartment_ID
JOIN Building b
    ON a.Building_ID = b.Building_ID
WHERE l.Status = 'Active';


-- Q4: Payment summary per lease

SELECT
    l.Lease_ID,
    t.Name AS Tenant,
    a.Number AS Flat_No,

    SUM(
        CASE
            WHEN p.Status = 'Paid' THEN p.Amount
            ELSE 0
        END
    ) AS Total_Paid,

    SUM(
        CASE
            WHEN p.Status = 'Pending' THEN p.Amount
            ELSE 0
        END
    ) AS Pending_Amount

FROM Lease l
JOIN Tenant t
    ON l.Tenant_ID = t.Tenant_ID
JOIN Apartment a
    ON l.Apartment_ID = a.Apartment_ID
LEFT JOIN Payment p
    ON l.Lease_ID = p.Lease_ID

GROUP BY l.Lease_ID, t.Name, a.Number;


-- Q5: Maintenance requests with assigned staff

SELECT
    mr.Request_ID,
    t.Name AS Resident,
    mr.Description,
    mr.Priority,
    COALESCE(ms.Name, 'Unassigned') AS Assigned_Staff,
    mr.Status

FROM MaintenanceRequest mr
JOIN Tenant t
    ON mr.Tenant_ID = t.Tenant_ID
LEFT JOIN MaintenanceStaff ms
    ON mr.Staff_ID = ms.Staff_ID

ORDER BY mr.Request_ID;


-- Q6: Amenity bookings

SELECT
    ab.Booking_ID,
    t.Name AS Resident,
    am.Name AS Amenity,
    ab.Booking_Date,
    ab.Start_Time,
    ab.End_Time,
    ab.Status

FROM AmenityBooking ab
JOIN Tenant t
    ON ab.Tenant_ID = t.Tenant_ID
JOIN Amenity am
    ON ab.Amenity_ID = am.Amenity_ID

ORDER BY ab.Booking_ID;


-- Q7: Visitors with the resident being visited

SELECT
    v.Visitor_ID,
    v.Name AS Visitor,
    t.Name AS Visiting,
    v.Visit_Date,
    v.Purpose,
    v.Entry_Time,
    v.Exit_Time

FROM Visitor v
JOIN Tenant t
    ON v.Tenant_ID = t.Tenant_ID

ORDER BY v.Visitor_ID;


-- Q8: Lossless-join check along the payment chain

SELECT
    (SELECT COUNT(*) FROM Payment) AS Payment_Rows,
    COUNT(*) AS Rebuilt_Joined_Rows

FROM Payment p
JOIN Lease l USING (Lease_ID)
JOIN Tenant t USING (Tenant_ID)
JOIN Apartment a USING (Apartment_ID)
JOIN Building b USING (Building_ID)
JOIN Owner o USING (Owner_ID);


-- Q9: Apartments with more than one Active lease
-- Expected output: Empty set

SELECT
    Apartment_ID,
    COUNT(*) AS Active_Leases

FROM Lease

WHERE Status = 'Active'

GROUP BY Apartment_ID

HAVING COUNT(*) > 1;
-- =========================================================
-- 7.4 STORED PROGRAMS: SUPPORT TABLE, 2 CURSORS,
--     2 PROCEDURES, 2 FUNCTIONS AND 2 TRIGGERS
-- =========================================================

CREATE TABLE IF NOT EXISTS PAYMENT_AUDIT (
    Audit_ID INT AUTO_INCREMENT PRIMARY KEY,
    Payment_ID INT NOT NULL,
    Lease_ID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Payment_Type VARCHAR(50),
    Payment_Status VARCHAR(20),
    Recorded_At DATETIME NOT NULL,
    Recorded_By VARCHAR(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DELIMITER $$

-- PROGRAM 1: Cursor - active leases expiring within N days
DROP PROCEDURE IF EXISTS sp_lease_expiry_report$$
CREATE PROCEDURE sp_lease_expiry_report(IN p_days INT, OUT p_rows INT)
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_lease INT;
    DECLARE v_tenant VARCHAR(120);
    DECLARE v_apartment VARCHAR(20);
    DECLARE v_end DATE;
    DECLARE v_rent DECIMAL(10,2);
    DECLARE v_state CHAR(5) DEFAULT '00000';
    DECLARE v_msg TEXT;

    DECLARE cur_expiring CURSOR FOR
        SELECT l.Lease_ID, t.Name, a.Number, l.End_Date, l.Rent
        FROM Lease l
        JOIN Tenant t ON t.Tenant_ID = l.Tenant_ID
        JOIN Apartment a ON a.Apartment_ID = l.Apartment_ID
        WHERE l.Status = 'Active'
          AND l.End_Date BETWEEN CURDATE()
              AND DATE_ADD(CURDATE(), INTERVAL p_days DAY)
        ORDER BY l.End_Date;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_state = RETURNED_SQLSTATE, v_msg = MESSAGE_TEXT;
        SET p_rows = -1;
        SELECT CONCAT('ERROR ', v_state, ': ', v_msg) AS Error_Message;
    END;

    IF p_days IS NULL OR p_days < 0 THEN
        SIGNAL SQLSTATE '45000'
        
        
            SET MESSAGE_TEXT = 'Days must be zero or greater';
    END IF;

    SET p_rows = 0;

    DROP TEMPORARY TABLE IF EXISTS tmp_lease_expiry;

    CREATE TEMPORARY TABLE tmp_lease_expiry (
        Lease_ID INT,
        Tenant_Name VARCHAR(120),
        Apartment_Number VARCHAR(20),
        Lease_End DATE,
        Days_Remaining INT,
        Monthly_Rent DECIMAL(10,2)
    );

    OPEN cur_expiring;

    expiry_loop: LOOP
        FETCH cur_expiring
        INTO v_lease, v_tenant, v_apartment, v_end, v_rent;

        IF v_done = 1 THEN
            LEAVE expiry_loop;
        END IF;

        INSERT INTO tmp_lease_expiry
        VALUES (
            v_lease,
            v_tenant,
            v_apartment,
            v_end,
            DATEDIFF(v_end, CURDATE()),
            v_rent
        );

        SET p_rows = p_rows + 1;
    END LOOP;

    CLOSE cur_expiring;

    SELECT * FROM tmp_lease_expiry ORDER BY Lease_End;

END$$


-- =========================================================
-- PROGRAM 2: CURSOR - PENDING PAYMENT REPORT
-- =========================================================

DROP PROCEDURE IF EXISTS sp_pending_payment_report$$

CREATE PROCEDURE sp_pending_payment_report(OUT p_rows INT)
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_payment INT;
    DECLARE v_lease INT;
    DECLARE v_tenant VARCHAR(120);
    DECLARE v_amount DECIMAL(10,2);
    DECLARE v_date DATE;

    DECLARE cur_pending CURSOR FOR
        SELECT p.Payment_ID, p.Lease_ID, t.Name,
               p.Amount, p.Payment_Date
        FROM Payment p
        JOIN Lease l ON l.Lease_ID = p.Lease_ID
        JOIN Tenant t ON t.Tenant_ID = l.Tenant_ID
        WHERE p.Status = 'Pending'
        ORDER BY p.Payment_Date, p.Payment_ID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SET p_rows = -1;
        RESIGNAL;
    END;

    SET p_rows = 0;

    DROP TEMPORARY TABLE IF EXISTS tmp_pending_payments;

    CREATE TEMPORARY TABLE tmp_pending_payments (
        Payment_ID INT,
        Lease_ID INT,
        Tenant_Name VARCHAR(120),
        Amount DECIMAL(10,2),
        Payment_Date DATE,
        Days_Pending INT
    );

    OPEN cur_pending;

    pending_loop: LOOP
        FETCH cur_pending
        INTO v_payment, v_lease, v_tenant, v_amount, v_date;

        IF v_done = 1 THEN
            LEAVE pending_loop;
        END IF;

        INSERT INTO tmp_pending_payments
        VALUES (
            v_payment,
            v_lease,
            v_tenant,
            v_amount,
            v_date,
            DATEDIFF(CURDATE(), v_date)
        );

        SET p_rows = p_rows + 1;
    END LOOP;

    CLOSE cur_pending;

    SELECT * FROM tmp_pending_payments ORDER BY Payment_Date;

END$$


-- =========================================================
-- PROGRAM 3: PROCEDURE - RECORD PAYMENT
-- =========================================================

DROP PROCEDURE IF EXISTS sp_record_payment$$

CREATE PROCEDURE sp_record_payment(
    IN p_lease_id INT,
    IN p_date DATE,
    IN p_amount DECIMAL(10,2),
    IN p_type VARCHAR(50),
    IN p_status VARCHAR(20),
    OUT p_message VARCHAR(250)
)
BEGIN
    DECLARE v_found INT DEFAULT 1;
    DECLARE v_lease_status VARCHAR(20);
    DECLARE v_new_id INT;
    DECLARE v_state CHAR(5) DEFAULT '00000';
    DECLARE v_msg TEXT;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_found = 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_state = RETURNED_SQLSTATE,
            v_msg = MESSAGE_TEXT;

        ROLLBACK;

        SET p_message = CONCAT(
            'FAILED (', v_state, '): ', v_msg
        );
    END;

    IF p_amount IS NULL OR p_amount <= 0
       OR p_date IS NULL
       OR p_type IS NULL
       OR p_status NOT IN ('Paid','Pending') THEN

        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Valid date, positive amount, type and payment status are required';
    END IF;

    START TRANSACTION;

    SELECT Status INTO v_lease_status
    FROM Lease
    WHERE Lease_ID = p_lease_id
    FOR UPDATE;

    IF v_found = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Lease does not exist';
    END IF;

    IF v_lease_status = 'Terminated' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Payment cannot be recorded for a terminated lease';
    END IF;

    INSERT INTO Payment (
        Lease_ID, Payment_Date, Amount, Type, Status
    )
    VALUES (
        p_lease_id, p_date, p_amount, p_type, p_status
    );

    SET v_new_id = LAST_INSERT_ID();

    COMMIT;

    SET p_message = CONCAT(
        'OK: payment ', v_new_id,
        ' recorded for lease ', p_lease_id
    );

END$$


-- =========================================================
-- PROGRAM 4: PROCEDURE - ASSIGN MAINTENANCE
-- =========================================================

DROP PROCEDURE IF EXISTS sp_assign_maintenance$$

CREATE PROCEDURE sp_assign_maintenance(
    IN p_request_id INT,
    IN p_staff_id INT,
    OUT p_message VARCHAR(250)
)
BEGIN
    DECLARE v_request_status VARCHAR(30);
    DECLARE v_staff_status VARCHAR(30);
    DECLARE v_found INT DEFAULT 1;
    DECLARE v_state CHAR(5) DEFAULT '00000';
    DECLARE v_msg TEXT;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_found = 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_state = RETURNED_SQLSTATE,
            v_msg = MESSAGE_TEXT;

        ROLLBACK;

        SET p_message = CONCAT(
            'FAILED (', v_state, '): ', v_msg
        );
    END;

    START TRANSACTION;

    SELECT Status INTO v_request_status
    FROM MaintenanceRequest
    WHERE Request_ID = p_request_id
    FOR UPDATE;

    IF v_found = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Maintenance request does not exist';
    END IF;

    IF v_request_status <> 'Open' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Only an Open request can be assigned';
    END IF;

    SET v_found = 1;

    SELECT Status INTO v_staff_status
    FROM MaintenanceStaff
    WHERE Staff_ID = p_staff_id;

    IF v_found = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Maintenance staff member does not exist';
    END IF;

    IF v_staff_status <> 'Active' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Only Active staff can be assigned';
    END IF;

    UPDATE MaintenanceRequest
    SET Staff_ID = p_staff_id,
        Status = 'In Progress'
    WHERE Request_ID = p_request_id;

    COMMIT;

    SET p_message = CONCAT(
        'OK: request ', p_request_id,
        ' assigned to staff ', p_staff_id
    );

END$$


-- =========================================================
-- PROGRAM 5: FUNCTION - APARTMENT AVAILABILITY
-- =========================================================

DROP FUNCTION IF EXISTS fn_apartment_is_available$$

CREATE FUNCTION fn_apartment_is_available(
    p_apartment_id INT,
    p_start DATE,
    p_end DATE
)
RETURNS TINYINT
READS SQL DATA
BEGIN
    DECLARE v_exists INT DEFAULT 0;
    DECLARE v_status VARCHAR(30);
    DECLARE v_conflict INT DEFAULT 0;

    IF p_apartment_id IS NULL
       OR p_start IS NULL
       OR p_end IS NULL
       OR p_end < p_start THEN

        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Valid apartment and date range are required';
    END IF;

    SELECT COUNT(*), MAX(Status)
    INTO v_exists, v_status
    FROM Apartment
    WHERE Apartment_ID = p_apartment_id;

    IF v_exists = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Apartment does not exist';
    END IF;

    IF v_status <> 'Available' THEN
        RETURN 0;
    END IF;

    SELECT COUNT(*) INTO v_conflict
    FROM Lease
    WHERE Apartment_ID = p_apartment_id
      AND Status IN ('Pending','Active')
      AND NOT (
          End_Date < p_start
          OR Start_Date > p_end
      );

    RETURN IF(v_conflict = 0, 1, 0);

END$$


-- =========================================================
-- PROGRAM 6: FUNCTION - TOTAL PAID AMOUNT
-- =========================================================

DROP FUNCTION IF EXISTS fn_lease_paid_total$$

CREATE FUNCTION fn_lease_paid_total(
    p_lease_id INT
)
RETURNS DECIMAL(12,2)
READS SQL DATA
BEGIN
    DECLARE v_exists INT DEFAULT 0;
    DECLARE v_total DECIMAL(12,2) DEFAULT 0;

    IF p_lease_id IS NULL THEN
        RETURN NULL;
    END IF;

    SELECT COUNT(*) INTO v_exists
    FROM Lease
    WHERE Lease_ID = p_lease_id;

    IF v_exists = 0 THEN
        RETURN NULL;
    END IF;

    SELECT COALESCE(SUM(Amount), 0)
    INTO v_total
    FROM Payment
    WHERE Lease_ID = p_lease_id
      AND Status = 'Paid';

    RETURN v_total;

END$$


-- =========================================================
-- PROGRAM 7: TRIGGER - PREVENT OVERLAPPING LEASES
-- =========================================================

DROP TRIGGER IF EXISTS trg_prevent_overlapping_lease_insert$$

CREATE TRIGGER trg_prevent_overlapping_lease_insert
BEFORE INSERT ON Lease
FOR EACH ROW
BEGIN
    DECLARE v_conflicts INT DEFAULT 0;

    IF NEW.Status IN ('Pending','Active') THEN

        SELECT COUNT(*) INTO v_conflicts
        FROM Lease
        WHERE Apartment_ID = NEW.Apartment_ID
          AND Status IN ('Pending','Active')
          AND NOT (
              End_Date < NEW.Start_Date
              OR Start_Date > NEW.End_Date
          );

        IF v_conflicts > 0 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT =
                'Lease rejected: apartment has an overlapping Pending or Active lease';
        END IF;

    END IF;

END$$


-- =========================================================
-- PROGRAM 8: TRIGGER - PAYMENT AUDIT
-- =========================================================

DROP TRIGGER IF EXISTS trg_payment_audit_after_insert$$

CREATE TRIGGER trg_payment_audit_after_insert
AFTER INSERT ON Payment
FOR EACH ROW
BEGIN

    INSERT INTO PAYMENT_AUDIT (
        Payment_ID,
        Lease_ID,
        Amount,
        Payment_Type,
        Payment_Status,
        Recorded_At,
        Recorded_By
    )
    VALUES (
        NEW.Payment_ID,
        NEW.Lease_ID,
        NEW.Amount,
        NEW.Type,
        NEW.Status,
        NOW(),
        CURRENT_USER()
    );

END$$


DELIMITER ;


-- =========================================================
-- CHECK STORED PROGRAMS
-- =========================================================

SHOW PROCEDURE STATUS
WHERE Db = 'ApartmentManagement';

SHOW FUNCTION STATUS
WHERE Db = 'ApartmentManagement';

SHOW TRIGGERS;


-- =========================================================
-- EXECUTION / DEMONSTRATION
-- =========================================================

-- D1: Lease expiry report

CALL sp_lease_expiry_report(30, @n);

SELECT @n AS Rows_Reported;


-- D2: Pending payment report

CALL sp_pending_payment_report(@n);

SELECT @n AS Rows_Reported;


-- D3: Record a new payment

CALL sp_record_payment(
    2,
    '2026-12-17',
    24000,
    'Monthly Rent',
    'Pending',
    @msg
);

SELECT @msg AS Result;


-- D4: Assign maintenance request

CALL sp_assign_maintenance(3, 1, @msg);

SELECT @msg AS Result;

SELECT Request_ID, Staff_ID, Status
FROM MaintenanceRequest
WHERE Request_ID = 3;


-- D5: Check apartment availability

SELECT
    fn_apartment_is_available(
        3, '2027-01-01', '2027-12-31'
    ) AS B204,

    fn_apartment_is_available(
        1, '2027-01-01', '2027-12-31'
    ) AS A301;


-- D6: Check total paid amount

SELECT
    fn_lease_paid_total(1) AS Lease_1,
    fn_lease_paid_total(2) AS Lease_2,
    fn_lease_paid_total(99) AS Lease_99;


-- D7: Check payment audit records

SELECT
    Audit_ID,
    Payment_ID,
    Lease_ID,
    Amount,
    Payment_Type,
    Payment_Status,
    Recorded_At,
    Recorded_By
FROM PAYMENT_AUDIT;


-- FINAL RECORDS

SELECT * FROM Payment;

SELECT * FROM MaintenanceRequest;