create database emergency;
use emergency;

CREATE TABLE Patients (
    Patient_ID CHAR(5) PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Admission_Time DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Vitals_Logs (
    Log_ID INT AUTO_INCREMENT PRIMARY KEY,
    Patient_ID CHAR(5),
    Heart_Rate INT CHECK (Heart_Rate > 0),
    Blood_Pressure VARCHAR(20),
    Record_Time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

INSERT INTO Patients (Patient_ID, Full_Name) 
VALUES 
('BN001', 'Lê Minh Hoàng'),
('BN002', 'Nguyễn Văn A'),
('BN003', 'Trần Thị B');

INSERT INTO Vitals_Logs (Patient_ID, Heart_Rate, Blood_Pressure, Record_Time) 
VALUES 
('BN001', 75, '120/80', '2026-05-05 08:00:00'), 
('BN001', 80, '118/75', '2026-05-05 09:00:00'), 
('BN002', 110, '140/90', '2026-05-05 08:30:00'), 
('BN002', 135, '150/95', '2026-05-05 09:30:00');

CREATE INDEX id_patient_record_time 
ON Vitals_Logs (Patient_ID, Record_Time);

CREATE VIEW ER_Dashboard_View AS
SELECT p.Patient_ID, p.Full_Name,
    COALESCE(CAST(v.Heart_Rate AS CHAR), 'Pending') AS Heart_Rate,
    v.Blood_Pressure,
    v.Record_Time,
    CASE 
        WHEN v.Heart_Rate > 120 OR v.Heart_Rate < 50 THEN 'CRITICAL'
        ELSE 'STABLE'
    END AS Urgency_Level
FROM Patients p
LEFT JOIN Vitals_Logs v ON p.Patient_ID = v.Patient_ID
AND v.Record_Time = (
    SELECT MAX(Record_Time) 
    FROM Vitals_Logs 
    WHERE Patient_ID = p.Patient_ID
);
-- drop database emergency;
select * from ER_Dashboard_View;