CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

CREATE TABLE departments(
dept_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
location VARCHAR(100)
);

CREATE TABLE doctors(
doctor_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
specialization VARCHAR(100),
phone VARCHAR(15),
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE patients(
patient_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
gender ENUM("Male","Female","Other"),
dob DATE,
phone VARCHAR(15),
address VARCHAR(255)
);


CREATE TABLE appointments(
appointment_id INT PRIMARY KEY AUTO_INCREMENT,
patient_id INT,
doctor_id INT,
appointment_date DATE,
appointment_time TIME,
reason VARCHAR(255),
FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);


CREATE TABLE treatments(
treatment_id INT PRIMARY KEY AUTO_INCREMENT,
appointment_id INT,
description TEXT,
treatment_date DATE,
cost DECIMAL(10,2),
FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);


-- ===== DEPARTMENTS DATA =====
INSERT INTO departments(name,location) VALUES
('Cardiology','Block A'),
('Neurology','Block B'),
('Pediatrics','Block C'),
('Orthopedics','Block D'),
('Oncology','Block E'),
('Emergency','Block F');


-- ===== DOCTORS DATA =====
INSERT INTO doctors(name,specialization,phone,dept_id) VALUES
('Dr. Alice Brown','Cardiologist','9876543210',1),
('Dr. John Smith','Neurologist','9123456780',2),
('Dr. Emma Wilson','Pediatrician','9988776655',3),
('Dr. Rajesh Kumar','Orthopedic Surgeon','9876543211',4),
('Dr. Priya Sharma','Oncologist','9876543212',5),
('Dr. Michael Chen','Emergency Medicine','9876543213',6),
('Dr. Sophia Martinez','Cardiologist','9876543214',1),
('Dr. James Wilson','Neurologist','9876543215',2);


-- ===== PATIENTS DATA =====
INSERT INTO patients(name,gender,dob,phone,address) VALUES
('Tom Hardy','Male','1985-06-15','9999999999','123 Elm Street'),
('Lisa Ray','Female','1982-11-02','8888888888','456 Maple Avenue'),
('Rahul Verma','Male','1990-03-20','9876543220','789 Oak Road'),
('Neha Gupta','Female','1988-07-12','9876543221','321 Pine Street'),
('Vikram Patel','Male','1975-09-08','9876543222','654 Cedar Lane'),
('Anjali Desai','Female','1992-01-25','9876543223','987 Birch Avenue'),
('Arjun Singh','Male','1980-05-30','9876543224','147 Spruce Road'),
('Priya Mishra','Female','1995-12-14','9876543225','258 Willow Street'),
('Rohan Sharma','Male','1987-08-19','9876543226','369 Ash Lane'),
('Kavya Nair','Female','1993-04-10','9876543227','741 Elm Street');


-- ===== APPOINTMENTS DATA =====
INSERT INTO appointments(patient_id,doctor_id,appointment_date,appointment_time,reason) VALUES
(1,1,'2026-05-15','10:00:00','Chest Pain'),
(2,3,'2026-05-15','11:30:00','Fever'),
(3,1,'2026-05-16','09:00:00','Blood Pressure Check'),
(4,2,'2026-05-16','14:00:00','Headache and Dizziness'),
(5,4,'2026-05-17','10:30:00','Knee Pain'),
(6,5,'2026-05-17','13:00:00','Cancer Screening'),
(7,6,'2026-05-18','11:00:00','Abdominal Pain'),
(8,3,'2026-05-18','15:00:00','Child Checkup'),
(9,2,'2026-05-19','14:00:00','Migraine'),
(10,4,'2026-05-20','10:00:00','Fracture Follow-up');


-- ===== TREATMENTS DATA =====
INSERT INTO treatments(appointment_id,description,treatment_date,cost) VALUES
(1,'ECG and Cardiac Medication','2026-05-15',2500.00),
(2,'Fever reducer and Blood Work','2026-05-15',1200.00),
(3,'Blood Pressure Monitoring','2026-05-16',800.00),
(4,'Neurological Examination','2026-05-16',1500.00),
(5,'X-ray and Knee Brace','2026-05-17',2000.00),
(6,'Biopsy and Pathology Report','2026-05-17',5000.00),
(7,'Ultrasound and Medication','2026-05-18',2200.00),
(8,'Pediatric Exam and Vaccines','2026-05-18',1000.00),
(9,'Migraine Treatment','2026-05-19',1800.00),
(10,'Follow-up X-rays','2026-05-20',1500.00);


-- ===== BASIC QUERIES =====
SELECT * FROM departments;
SELECT * FROM doctors;
SELECT * FROM patients;
SELECT * FROM appointments;
SELECT * FROM treatments;

-- ===== QUERY 1: Department Doctors =====
SELECT d.name from doctors d
JOIN departments dept ON d.dept_id=dept.dept_id
WHERE dept.name='Cardiology';

-- ===== QUERY 2: Patient Appointment History =====
SELECT a.appointment_date,a.appointment_time,doc.name AS doctor_name, a.reason
FROM appointments a
JOIN doctors doc ON a.doctor_id=doc.doctor_id
WHERE a.patient_id=1;

-- ===== QUERY 3: Patient Treatment Cost Summary =====
SELECT p.name,SUM(t.cost) AS total_spent
FROM treatments t
JOIN appointments a ON t.appointment_id=a.appointment_id
JOIN patients p ON a.patient_id=p.patient_id
GROUP BY p.name
ORDER BY total_spent DESC;

-- ===== QUERY 4: Doctor Performance Report =====
SELECT d.name AS doctor_name,
    COUNT(a.appointment_id) AS appointments_handled,
    SUM(t.cost) AS revenue_generated
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
LEFT JOIN treatments t ON a.appointment_id = t.appointment_id
GROUP BY d.doctor_id, d.name
ORDER BY revenue_generated DESC;