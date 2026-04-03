CREATE DATABASE ADS_Dental;
USE ADS_Dental;

-- Dentist
CREATE TABLE Dentist (
    dentist_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone VARCHAR(20),
    email VARCHAR(100),
    specialization VARCHAR(100)
);

-- Patient
CREATE TABLE Patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone VARCHAR(20),
    email VARCHAR(100),
    address VARCHAR(255),
    date_of_birth DATE
);

-- Surgery Location
CREATE TABLE SurgeryLocation (
    surgery_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    address VARCHAR(255),
    phone VARCHAR(20)
);

-- Appointment
CREATE TABLE Appointment (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_date DATE,
    appointment_time TIME,
    dentist_id INT,
    patient_id INT,
    surgery_id INT,
    status VARCHAR(20),

    FOREIGN KEY (dentist_id) REFERENCES Dentist(dentist_id),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (surgery_id) REFERENCES SurgeryLocation(surgery_id)
);

-- Bill
CREATE TABLE Bill (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    amount DECIMAL(10,2),
    is_paid BOOLEAN,

    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id)
);


-- Dentists
INSERT INTO Dentist (first_name, last_name, phone, email, specialization)
VALUES
('John', 'Smith', '123456', 'john@ads.com', 'Orthodontist'),
('Emily', 'Clark', '654321', 'emily@ads.com', 'Dentist'),
('David', 'Lee', '987654', 'david@ads.com', 'Surgeon');

-- Patients
INSERT INTO Patient (first_name, last_name, phone, email, address, date_of_birth)
VALUES
('Alice', 'Brown', '111111', 'alice@mail.com', 'NY', '1995-02-10'),
('Bob', 'White', '222222', 'bob@mail.com', 'CA', '1990-06-15');

-- Surgery Locations
INSERT INTO SurgeryLocation (name, address, phone)
VALUES
('ADS Clinic A', 'Texas', '999999'),
('ADS Clinic B', 'California', '888888');

-- Appointments
INSERT INTO Appointment (appointment_date, appointment_time, dentist_id, patient_id, surgery_id, status)
VALUES
('2026-04-10', '10:00:00', 1, 1, 1, 'Scheduled'),
('2026-04-11', '11:00:00', 2, 2, 2, 'Scheduled');

-- Bills
INSERT INTO Bill (patient_id, amount, is_paid)
VALUES
(1, 200.00, FALSE),
(2, 150.00, TRUE);


SELECT * 
FROM Dentist
ORDER BY last_name ASC;

SELECT a.*, p.first_name, p.last_name, p.phone
FROM Appointment a
JOIN Patient p ON a.patient_id = p.patient_id
WHERE a.dentist_id = 1;

SELECT a.*, s.name AS surgery_name
FROM Appointment a
JOIN SurgeryLocation s ON a.surgery_id = s.surgery_id;

SELECT *
FROM Appointment
WHERE patient_id = 1
AND appointment_date = '2026-04-10';