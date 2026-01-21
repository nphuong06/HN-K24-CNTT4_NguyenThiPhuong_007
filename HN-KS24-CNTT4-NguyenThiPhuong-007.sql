
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15) UNIQUE,
    gender VARCHAR(10) NOT NULL,
    date_of_birth DATE CHECK (date_of_birth < CURDATE())
);

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15) UNIQUE,
    rating DECIMAL(2,1) DEFAULT 5.0 CHECK (rating BETWEEN 0 AND 5)
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_time DATETIME NOT NULL,
    fee DECIMAL(10,2) CHECK (fee > 0),
    status VARCHAR(20) 
        CHECK (status IN ('Booked', 'Completed', 'Cancelled')),

    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Visit_Log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    record_id INT,
    doctor_id INT,
    log_time DATETIME NOT NULL,
    note TEXT,

    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);
INSERT INTO Patients (patient_id, full_name, phone_number, gender, date_of_birth)
VALUES
(1, 'Nguyen Thi Lan',  '901234567', 'Female', '1999-03-12'),
(2, 'Tran Van Minh',   '902345678', 'Male',   '1996-11-25'),
(3, 'Le Hoai Phuong',  '913456789', 'Female', '2001-07-08'),
(4, 'Pham Duc Anh', '984567890', 'Male', '1998-19-01'),
(5, 'Hoang Ngoc Mai', '975678901', 'Female', '2000-09-30');
INSERT INTO Doctors (doctor_id, full_name, specialty, phone_number, rating)
VALUES
(1, 'BS. Nguyen Van Hai', 'Noi', '931112223', '4.8'),
(2, 'BS. Tran Thu Ha', 'Nhi', '932223334', '5'),
(3, 'BS. Le Quoc Tuan', 'Ngoai', '933334445', '4.6'),
(4, 'BS. Pham Minh Chau', 'Da lieu', '934445556', '4.9'),
(5, 'BS. Hoang Gia Bao', 'Tim mach', '935556667', '4.7');
INSERT INTO Visit_log (log_id, record_id, doctor_id, log_time, note) VALUES
(1, '8003', '1', '2004-05-20 9:05', 'Da kham lan dau'),
(2, '8001', '2', '2004-05-20 10:05', 'Hoan tat kham'),
(3, '8004', '3', '2004-05-20 11:10', 'Tu van vat ly tri lieu'),
(4, '8002', '5', '2004-05-21 8:10', 'Huong dan tai kham'),
(5, '8005', '4', '2004-05-21 9:10', 'Benh nhan huy hen');













