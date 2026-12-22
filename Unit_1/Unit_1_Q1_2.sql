-- Name: Busra Khatun
-- Roll Number: RU-25-10416
-- Unit Number: 1
-- Question Number: 1.2
-- Practical Title: Relational Database Design for a Clinic
-- Database: PostgreSQL

DROP TABLE IF EXISTS prescription, appointment, doctor, patient CASCADE;

CREATE TABLE patient (
    patient_id SERIAL PRIMARY KEY,
    patient_name VARCHAR(60) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    date_of_birth DATE,
    address VARCHAR(120)
);

CREATE TABLE doctor (
    doctor_id SERIAL PRIMARY KEY,
    doctor_name VARCHAR(60) NOT NULL,
    specialization VARCHAR(50) NOT NULL
);

CREATE TABLE appointment (
    appointment_id SERIAL PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES patient(patient_id),
    doctor_id INT NOT NULL REFERENCES doctor(doctor_id),
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled'
        CHECK (status IN ('Scheduled', 'Completed', 'Cancelled'))
);

CREATE TABLE prescription (
    prescription_id SERIAL PRIMARY KEY,
    appointment_id INT NOT NULL REFERENCES appointment(appointment_id),
    medicine_name VARCHAR(80) NOT NULL,
    dosage VARCHAR(40) NOT NULL
);

INSERT INTO patient (patient_name, phone, date_of_birth, address) VALUES
('Ayesha Khan', '9876500011', '2004-03-12', 'Bhilai'),
('Rahul Verma', '9876500012', '2003-07-21', 'Raipur');

INSERT INTO doctor (doctor_name, specialization) VALUES
('Dr. Meera Singh', 'General Medicine'),
('Dr. Arjun Patel', 'Dermatology');

INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, status) VALUES
(1, 1, '2026-12-23', '10:00', 'Scheduled'),
(2, 2, '2026-12-24', '11:30', 'Completed');

INSERT INTO prescription (appointment_id, medicine_name, dosage) VALUES
(2, 'Medicine A', 'One tablet daily');

SELECT * FROM patient;
SELECT * FROM doctor;
SELECT * FROM appointment;
SELECT * FROM prescription;
