CREATE DATABASE session11_3;
USE  session11_3;

CREATE TABLE IF NOT EXISTS Billing_Test (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100),
    patient_type VARCHAR(20), -- BHYT, VIP, THUONG
    total_cost DECIMAL(18,2)
);
INSERT INTO Billing_Test (patient_name, patient_type, total_cost) VALUES
('Nguyen Van A', 'BHYT', 1000000),   
('Tran Thi B', 'VIP', 1000000),      
('Le Van C', 'THUONG', 1000000),     
('Pham Van D', 'BHYT', -500000);     
DELIMITER //

CREATE PROCEDURE CalculateFinalBill(IN p_total_cost DECIMAL(18,2), IN p_patient_type VARCHAR(20), OUT o_final_amount DECIMAL(18,2), OUT o_message VARCHAR(255))
BEGIN
    IF p_total_cost < 0 THEN
        SET o_final_amount = 0;
        SET o_message = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        CASE p_patient_type
            WHEN 'BHYT' THEN
                SET o_final_amount = p_total_cost * 0.2;
            WHEN 'VIP' THEN
                SET o_final_amount = p_total_cost * 0.9;
            WHEN 'THUONG' THEN
                SET o_final_amount = p_total_cost;
            ELSE
                SET o_final_amount = p_total_cost;
        END CASE;
        SET o_message = 'Đã tính toán xong';
    END IF;
END //

DELIMITER ;
-- Kiểm thử
-- 1. BHYT 
SET @amount = 0;
SET @msg = '';
CALL CalculateFinalBill(1000000, 'BHYT', @amount, @msg);
SELECT @amount, @msg;
-- 2. VIP 
CALL CalculateFinalBill(1000000, 'VIP', @amount, @msg);
SELECT @amount, @msg; 
-- 3. THUONG 
CALL CalculateFinalBill(1000000, 'THUONG', @amount, @msg);
SELECT @amount, @msg; 
-- 4. Lỗi chi phí âm 
CALL CalculateFinalBill(-500000, 'BHYT', @amount, @msg);
SELECT @amount, @msg;