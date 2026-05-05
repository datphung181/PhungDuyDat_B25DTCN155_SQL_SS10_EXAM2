CREATE DATABASE test_index;
USE test_index;

-- Tạo bảng Patients
CREATE TABLE Patients (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone     VARCHAR(15),
    Age       INT,
    Address   VARCHAR(200)
);

-- Procedure seed 500,000 dòng
DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('090', i),
            FLOOR(RAND() * 100),
            'Ho Chi Minh City'
        );
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL SeedPatients();


SET profiling = 1;
SELECT * FROM Patients WHERE Phone = '090123456';
SHOW PROFILES;          

EXPLAIN SELECT * FROM Patients WHERE Phone = '090123456';

CREATE INDEX idx_phone ON Patients(Phone);

SELECT * FROM Patients WHERE Phone = '090123456';
SHOW PROFILES;       

EXPLAIN SELECT * FROM Patients WHERE Phone = '090123456';
